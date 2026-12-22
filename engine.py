import clips

class Engine:
    def __init__(self, folder):
        self.env = clips.Environment()
        self.env.load(str(folder / "facts.clp"))
        self.env.load(str(folder / "rules.clp"))
        self.question = None

    def restart(self):
        self.env.reset()
        return self.run()

    def run(self):
        self.question = None
        self.env.run()

        questions = []
        results = []
        for fact in self.env.facts():
            if fact.template.name == "pytanie-aktywne":
                questions.append(fact)
            elif fact.template.name == "rekomendacja":
                results.append(fact)

        if len(questions) + len(results) == 0:
            raise RuntimeError("Brak pytania lub rekomendacji. Sprawdź reguły CLIPS.")
        if len(questions) + len(results) > 1:
            raise RuntimeError("Konflikt reguł. Otrzymano kilka pytań lub wyników.")

        if results:
            return {"tytul": results[0]["tytul"]}

        q = questions[0]
        key = q["id"]
        mode = q["typ-wyboru"]
        options = list(q["opcje"])

        if len(options) != len(set(options)):
            raise RuntimeError("Pytanie ma powtarzające się opcje.")

        self.question = (key, mode, options)
        return {"id": key, "typ": mode, "opcje": options}

    def answer(self, selected):
        if self.question is None:
            raise RuntimeError("Brak aktywnego pytania.")

        key, mode, options = self.question
        if not selected or (mode == "single" and len(selected) != 1):
            raise ValueError("Nieprawidłowa liczba odpowiedzi.")
        if len(set(selected)) != len(selected) or not set(selected).issubset(options):
            raise ValueError("Nieprawidłowa odpowiedź.")

        template = self.env.find_template("odpowiedz")
        for option in options:
            if option in selected:
                template.assert_fact(pytanie=key, wartosc=option)

        for fact in list(self.env.facts()):
            if fact.template.name == "pytanie-aktywne":
                fact.retract()

        return self.run()