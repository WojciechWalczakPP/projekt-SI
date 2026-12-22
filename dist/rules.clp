(defrule rozpoznaj-komediodramat
    (odpowiedz (pytanie gatunek) (wartosc dramat))
    (odpowiedz (pytanie gatunek) (wartosc komedia))
    =>
    (assert (preferencja (cecha komediodramat))))

(defrule rozpoznaj-dramat-fantastyczny
    (odpowiedz (pytanie gatunek) (wartosc dramat))
    (not (odpowiedz (pytanie gatunek) (wartosc komedia)))
    (odpowiedz (pytanie fantastyka) (wartosc tak))
    =>
    (assert (preferencja (cecha dramat-fantastyczny))))

(defrule rozpoznaj-mroczna-fantastyka
    (preferencja (cecha dramat-fantastyczny))
    (odpowiedz (pytanie brutalnosc) (wartosc tak))
    =>
    (assert (preferencja (cecha mroczna-fantastyka))))

(defrule rozpoznaj-fantastyka-przygodowa
    (preferencja (cecha dramat-fantastyczny))
    (odpowiedz (pytanie brutalnosc) (wartosc nie))
    =>
    (assert (preferencja (cecha fantastyka-przygodowa))))

(defrule rozpoznaj-dramat-realistyczny
    (odpowiedz (pytanie gatunek) (wartosc dramat))
    (not (odpowiedz (pytanie gatunek) (wartosc komedia)))
    (odpowiedz (pytanie fantastyka) (wartosc nie))
    =>
    (assert (preferencja (cecha dramat-realistyczny))))

(defrule rozpoznaj-dramat-polityczny
    (preferencja (cecha dramat-realistyczny))
    (odpowiedz (pytanie polityka) (wartosc tak))
    =>
    (assert (preferencja (cecha dramat-polityczny))))

(defrule rozpoznaj-polityka-bez-sensacji
    (preferencja (cecha dramat-polityczny))
    (odpowiedz (pytanie akcja) (wartosc nie))
    (odpowiedz (pytanie romans) (wartosc nie))
    =>
    (assert (preferencja (cecha polityka-bez-sensacji))))

(defrule rozpoznaj-dramat-obyczajowy
    (preferencja (cecha dramat-realistyczny))
    (odpowiedz (pytanie polityka) (wartosc nie))
    (odpowiedz (pytanie wzruszenia) (wartosc tak))
    =>
    (assert (preferencja (cecha dramat-obyczajowy))))

(defrule rozpoznaj-dramat-kryminalny
    (preferencja (cecha dramat-realistyczny))
    (odpowiedz (pytanie polityka) (wartosc nie))
    (odpowiedz (pytanie wzruszenia) (wartosc nie))
    (odpowiedz (pytanie kryminal) (wartosc tak))
    =>
    (assert (preferencja (cecha dramat-kryminalny))))

(defrule rozpoznaj-kryminal-sledczy
    (preferencja (cecha dramat-kryminalny))
    (odpowiedz (pytanie przestepcy) (wartosc nie))
    =>
    (assert (preferencja (cecha kryminal-sledczy))))

(defrule rozpoznaj-dramat-bez-sledztwa
    (preferencja (cecha dramat-realistyczny))
    (odpowiedz (pytanie polityka) (wartosc nie))
    (odpowiedz (pytanie wzruszenia) (wartosc nie))
    (odpowiedz (pytanie kryminal) (wartosc nie))
    =>
    (assert (preferencja (cecha dramat-bez-sledztwa))))

(defrule rozpoznaj-czarna-komedia
    (odpowiedz (pytanie gatunek) (wartosc komedia))
    (not (odpowiedz (pytanie gatunek) (wartosc dramat)))
    (odpowiedz (pytanie moralnosc) (wartosc tak))
    =>
    (assert (preferencja (cecha czarna-komedia))))

(defrule rozpoznaj-komedia-z-bohaterka
    (odpowiedz (pytanie gatunek) (wartosc komedia))
    (not (odpowiedz (pytanie gatunek) (wartosc dramat)))
    (odpowiedz (pytanie moralnosc) (wartosc nie))
    (odpowiedz (pytanie bohaterki) (wartosc tak))
    =>
    (assert (preferencja (cecha komedia-z-bohaterka))))

(defrule rozpoznaj-komedia-zespolowa
    (odpowiedz (pytanie gatunek) (wartosc komedia))
    (not (odpowiedz (pytanie gatunek) (wartosc dramat)))
    (odpowiedz (pytanie moralnosc) (wartosc nie))
    (odpowiedz (pytanie bohaterki) (wartosc nie))
    =>
    (assert (preferencja (cecha komedia-zespolowa))))

(defrule rozpoznaj-komedia-towarzyska
    (preferencja (cecha komedia-zespolowa))
    (odpowiedz (pytanie praca) (wartosc nie))
    (odpowiedz (pytanie liceum) (wartosc nie))
    =>
    (assert (preferencja (cecha komedia-towarzyska))))

(defrule pytaj-gatunek
    (not (odpowiedz (pytanie gatunek)))
    =>
    (assert (pytanie-aktywne (id gatunek) (typ-wyboru multi) (opcje dramat komedia))))

(defrule pytaj-fantastyka
    (odpowiedz (pytanie gatunek) (wartosc dramat))
    (not (odpowiedz (pytanie gatunek) (wartosc komedia)))
    (not (odpowiedz (pytanie fantastyka)))
    =>
    (assert (pytanie-aktywne (id fantastyka) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-brutalnosc
    (preferencja (cecha dramat-fantastyczny))
    (not (odpowiedz (pytanie brutalnosc)))
    =>
    (assert (pytanie-aktywne (id brutalnosc) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-zombie
    (preferencja (cecha mroczna-fantastyka))
    (not (odpowiedz (pytanie zombie)))
    =>
    (assert (pytanie-aktywne (id zombie) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-wampiry
    (preferencja (cecha mroczna-fantastyka))
    (odpowiedz (pytanie zombie) (wartosc nie))
    (not (odpowiedz (pytanie wampiry)))
    =>
    (assert (pytanie-aktywne (id wampiry) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-brytyjczycy
    (preferencja (cecha fantastyka-przygodowa))
    (not (odpowiedz (pytanie brytyjczycy)))
    =>
    (assert (pytanie-aktywne (id brytyjczycy) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-polityka
    (preferencja (cecha dramat-realistyczny))
    (not (odpowiedz (pytanie polityka)))
    =>
    (assert (pytanie-aktywne (id polityka) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-akcja
    (preferencja (cecha dramat-polityczny))
    (not (odpowiedz (pytanie akcja)))
    =>
    (assert (pytanie-aktywne (id akcja) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-romans
    (preferencja (cecha dramat-polityczny))
    (odpowiedz (pytanie akcja) (wartosc nie))
    (not (odpowiedz (pytanie romans)))
    =>
    (assert (pytanie-aktywne (id romans) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-ton
    (preferencja (cecha polityka-bez-sensacji))
    (not (odpowiedz (pytanie ton)))
    =>
    (assert (pytanie-aktywne (id ton) (typ-wyboru single) (opcje optymistyczny cyniczny))))

(defrule pytaj-wzruszenia
    (preferencja (cecha dramat-realistyczny))
    (odpowiedz (pytanie polityka) (wartosc nie))
    (not (odpowiedz (pytanie wzruszenia)))
    =>
    (assert (pytanie-aktywne (id wzruszenia) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-futbol
    (preferencja (cecha dramat-obyczajowy))
    (not (odpowiedz (pytanie futbol)))
    =>
    (assert (pytanie-aktywne (id futbol) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-szpital
    (preferencja (cecha dramat-obyczajowy))
    (odpowiedz (pytanie futbol) (wartosc nie))
    (not (odpowiedz (pytanie szpital)))
    =>
    (assert (pytanie-aktywne (id szpital) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-kryminal
    (preferencja (cecha dramat-realistyczny))
    (odpowiedz (pytanie polityka) (wartosc nie))
    (odpowiedz (pytanie wzruszenia) (wartosc nie))
    (not (odpowiedz (pytanie kryminal)))
    =>
    (assert (pytanie-aktywne (id kryminal) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-przestepcy
    (preferencja (cecha dramat-kryminalny))
    (not (odpowiedz (pytanie przestepcy)))
    =>
    (assert (pytanie-aktywne (id przestepcy) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-sledztwo
    (preferencja (cecha kryminal-sledczy))
    (not (odpowiedz (pytanie sledztwo)))
    =>
    (assert (pytanie-aktywne (id sledztwo) (typ-wyboru single) (opcje dowody psychologia))))

(defrule pytaj-metamfetamina
    (preferencja (cecha dramat-bez-sledztwa))
    (not (odpowiedz (pytanie metamfetamina)))
    =>
    (assert (pytanie-aktywne (id metamfetamina) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-sceneria
    (preferencja (cecha komediodramat))
    (not (odpowiedz (pytanie sceneria)))
    =>
    (assert (pytanie-aktywne (id sceneria) (typ-wyboru single) (opcje miasteczko wiezienie))))

(defrule pytaj-moralnosc
    (odpowiedz (pytanie gatunek) (wartosc komedia))
    (not (odpowiedz (pytanie gatunek) (wartosc dramat)))
    (not (odpowiedz (pytanie moralnosc)))
    =>
    (assert (pytanie-aktywne (id moralnosc) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-relacje
    (preferencja (cecha czarna-komedia))
    (not (odpowiedz (pytanie relacje)))
    =>
    (assert (pytanie-aktywne (id relacje) (typ-wyboru single) (opcje przyjaciele rodzina))))

(defrule pytaj-bohaterki
    (odpowiedz (pytanie gatunek) (wartosc komedia))
    (not (odpowiedz (pytanie gatunek) (wartosc dramat)))
    (odpowiedz (pytanie moralnosc) (wartosc nie))
    (not (odpowiedz (pytanie bohaterki)))
    =>
    (assert (pytanie-aktywne (id bohaterki) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-handel
    (preferencja (cecha komedia-z-bohaterka))
    (not (odpowiedz (pytanie handel)))
    =>
    (assert (pytanie-aktywne (id handel) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-aktorka
    (preferencja (cecha komedia-z-bohaterka))
    (odpowiedz (pytanie handel) (wartosc nie))
    (not (odpowiedz (pytanie aktorka)))
    =>
    (assert (pytanie-aktywne (id aktorka) (typ-wyboru single) (opcje tina-fey amy-poehler))))

(defrule pytaj-praca
    (preferencja (cecha komedia-zespolowa))
    (not (odpowiedz (pytanie praca)))
    =>
    (assert (pytanie-aktywne (id praca) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-liceum
    (preferencja (cecha komedia-zespolowa))
    (odpowiedz (pytanie praca) (wartosc nie))
    (not (odpowiedz (pytanie liceum)))
    =>
    (assert (pytanie-aktywne (id liceum) (typ-wyboru single) (opcje tak nie))))

(defrule pytaj-spotkania
    (preferencja (cecha komedia-towarzyska))
    (not (odpowiedz (pytanie spotkania)))
    =>
    (assert (pytanie-aktywne (id spotkania) (typ-wyboru single) (opcje bar kawiarnia))))

(defrule rek-the-walking-dead
    (preferencja (cecha mroczna-fantastyka))
    (odpowiedz (pytanie zombie) (wartosc tak))
    =>
    (assert (rekomendacja (tytul the-walking-dead))))

(defrule rek-the-vampire-diaries
    (preferencja (cecha mroczna-fantastyka))
    (odpowiedz (pytanie zombie) (wartosc nie))
    (odpowiedz (pytanie wampiry) (wartosc tak))
    =>
    (assert (rekomendacja (tytul the-vampire-diaries))))

(defrule rek-supernatural
    (preferencja (cecha mroczna-fantastyka))
    (odpowiedz (pytanie zombie) (wartosc nie))
    (odpowiedz (pytanie wampiry) (wartosc nie))
    =>
    (assert (rekomendacja (tytul supernatural))))

(defrule rek-doctor-who
    (preferencja (cecha fantastyka-przygodowa))
    (odpowiedz (pytanie brytyjczycy) (wartosc tak))
    =>
    (assert (rekomendacja (tytul doctor-who))))

(defrule rek-lost
    (preferencja (cecha fantastyka-przygodowa))
    (odpowiedz (pytanie brytyjczycy) (wartosc nie))
    =>
    (assert (rekomendacja (tytul lost))))

(defrule rek-twenty-four
    (preferencja (cecha dramat-polityczny))
    (odpowiedz (pytanie akcja) (wartosc tak))
    =>
    (assert (rekomendacja (tytul twenty-four))))

(defrule rek-scandal
    (preferencja (cecha dramat-polityczny))
    (odpowiedz (pytanie akcja) (wartosc nie))
    (odpowiedz (pytanie romans) (wartosc tak))
    =>
    (assert (rekomendacja (tytul scandal))))

(defrule rek-the-west-wing
    (preferencja (cecha polityka-bez-sensacji))
    (odpowiedz (pytanie ton) (wartosc optymistyczny))
    =>
    (assert (rekomendacja (tytul the-west-wing))))

(defrule rek-house-of-cards
    (preferencja (cecha polityka-bez-sensacji))
    (odpowiedz (pytanie ton) (wartosc cyniczny))
    =>
    (assert (rekomendacja (tytul house-of-cards))))

(defrule rek-friday-night-lights
    (preferencja (cecha dramat-obyczajowy))
    (odpowiedz (pytanie futbol) (wartosc tak))
    =>
    (assert (rekomendacja (tytul friday-night-lights))))

(defrule rek-greys-anatomy
    (preferencja (cecha dramat-obyczajowy))
    (odpowiedz (pytanie futbol) (wartosc nie))
    (odpowiedz (pytanie szpital) (wartosc tak))
    =>
    (assert (rekomendacja (tytul greys-anatomy))))

(defrule rek-parenthood
    (preferencja (cecha dramat-obyczajowy))
    (odpowiedz (pytanie futbol) (wartosc nie))
    (odpowiedz (pytanie szpital) (wartosc nie))
    =>
    (assert (rekomendacja (tytul parenthood))))

(defrule rek-dexter
    (preferencja (cecha dramat-kryminalny))
    (odpowiedz (pytanie przestepcy) (wartosc tak))
    =>
    (assert (rekomendacja (tytul dexter))))

(defrule rek-csi-miami
    (preferencja (cecha kryminal-sledczy))
    (odpowiedz (pytanie sledztwo) (wartosc dowody))
    =>
    (assert (rekomendacja (tytul csi-miami))))

(defrule rek-criminal-minds
    (preferencja (cecha kryminal-sledczy))
    (odpowiedz (pytanie sledztwo) (wartosc psychologia))
    =>
    (assert (rekomendacja (tytul criminal-minds))))

(defrule rek-breaking-bad
    (preferencja (cecha dramat-bez-sledztwa))
    (odpowiedz (pytanie metamfetamina) (wartosc tak))
    =>
    (assert (rekomendacja (tytul breaking-bad))))

(defrule rek-mad-men
    (preferencja (cecha dramat-bez-sledztwa))
    (odpowiedz (pytanie metamfetamina) (wartosc nie))
    =>
    (assert (rekomendacja (tytul mad-men))))

(defrule rek-gilmore-girls
    (preferencja (cecha komediodramat))
    (odpowiedz (pytanie sceneria) (wartosc miasteczko))
    =>
    (assert (rekomendacja (tytul gilmore-girls))))

(defrule rek-oitnb
    (preferencja (cecha komediodramat))
    (odpowiedz (pytanie sceneria) (wartosc wiezienie))
    =>
    (assert (rekomendacja (tytul oitnb))))

(defrule rek-always-sunny
    (preferencja (cecha czarna-komedia))
    (odpowiedz (pytanie relacje) (wartosc przyjaciele))
    =>
    (assert (rekomendacja (tytul always-sunny))))

(defrule rek-arrested-development
    (preferencja (cecha czarna-komedia))
    (odpowiedz (pytanie relacje) (wartosc rodzina))
    =>
    (assert (rekomendacja (tytul arrested-development))))

(defrule rek-weeds
    (preferencja (cecha komedia-z-bohaterka))
    (odpowiedz (pytanie handel) (wartosc tak))
    =>
    (assert (rekomendacja (tytul weeds))))

(defrule rek-thirty-rock
    (preferencja (cecha komedia-z-bohaterka))
    (odpowiedz (pytanie handel) (wartosc nie))
    (odpowiedz (pytanie aktorka) (wartosc tina-fey))
    =>
    (assert (rekomendacja (tytul thirty-rock))))

(defrule rek-parks-and-recreation
    (preferencja (cecha komedia-z-bohaterka))
    (odpowiedz (pytanie handel) (wartosc nie))
    (odpowiedz (pytanie aktorka) (wartosc amy-poehler))
    =>
    (assert (rekomendacja (tytul parks-and-recreation))))

(defrule rek-the-office
    (preferencja (cecha komedia-zespolowa))
    (odpowiedz (pytanie praca) (wartosc tak))
    =>
    (assert (rekomendacja (tytul the-office))))

(defrule rek-freaks-and-geeks
    (preferencja (cecha komedia-zespolowa))
    (odpowiedz (pytanie praca) (wartosc nie))
    (odpowiedz (pytanie liceum) (wartosc tak))
    =>
    (assert (rekomendacja (tytul freaks-and-geeks))))

(defrule rek-how-i-met-your-mother
    (preferencja (cecha komedia-towarzyska))
    (odpowiedz (pytanie spotkania) (wartosc bar))
    =>
    (assert (rekomendacja (tytul how-i-met-your-mother))))

(defrule rek-friends
    (preferencja (cecha komedia-towarzyska))
    (odpowiedz (pytanie spotkania) (wartosc kawiarnia))
    =>
    (assert (rekomendacja (tytul friends))))
