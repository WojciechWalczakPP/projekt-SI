import json
import sys
import tkinter as tk
from pathlib import Path
from tkinter import messagebox

from engine import Engine

class App:
    def __init__(self, root, folder):
        self.root = root
        self.engine = Engine(folder)
        self.data = json.loads((folder / "zasoby.json").read_text(encoding="utf-8-sig"))
        self.ui = self.data["ui"]
        self.history = []
        self.position = 0
        self.option_frames = {}
        self.option_widgets = {}
        self.multi = {}
        self.single = tk.StringVar(value="__none__")
        self.current_id = None

        root.title(self.ui["window_title"])
        root.configure(bg="#F4F5F7")
        root.minsize(580, 440)
        root.option_add("*Font", "{Segoe UI} 11")

        self.body = tk.Frame(root, bg="white", padx=24, pady=20)
        self.body.pack(fill="both", expand=True, padx=20, pady=(20, 0))

        controls = tk.Frame(root, bg="#F4F5F7")
        controls.pack(fill="x", padx=20, pady=16)

        tk.Button(
            controls,
            text=self.ui["btn_restart"],
            command=self.restart,
            bg="white",
            relief="flat",
            cursor="hand2",
            padx=16,
            pady=6,
        ).pack(side="left")

        self.next = tk.Button(
            controls,
            text=self.ui["btn_next"],
            command=self.submit,
            bg="#AE1534",
            fg="white",
            relief="flat",
            cursor="hand2",
            padx=32,
            pady=6,
        )
        self.back = tk.Button(
            controls,
            text=self.ui["btn_back"],
            command=self.go_back,
            bg="white",
            relief="flat",
            cursor="hand2",
            padx=18,
            pady=6,
        )
        self.restart()

    def label(self, text, size=11, weight="normal"):
        tk.Label(
            self.body,
            text=text,
            bg="white",
            fg="#202633",
            font=("Segoe UI", size, weight),
            wraplength=480,
            justify="left",
        ).pack(anchor="w", pady=6)

    def restart(self):
        self.history.clear()
        self.position = 0
        self.update_screen(self.engine.restart)

    def go_back(self):
        if self.position > 0:
            self.position -= 1
            self.update_screen(self.restore)

    def restore(self):
        state = self.engine.restart()
        for key, selected in self.history[: self.position]:
            if state.get("id") != key:
                raise RuntimeError(self.ui["error_history"])
            state = self.engine.answer(selected)
        return state

    def update_screen(self, action):
        self.back.pack_forget()
        self.next.pack_forget()
        self.next.config(state="disabled")
        for widget in self.body.winfo_children():
            widget.destroy()

        try:
            state = action()
            if "tytul" in state:
                result = self.data["rekomendacje"][state["tytul"]]
                self.label(self.ui["rec_header"])
                self.label(result["nazwa"], 17, "bold")
                self.label(self.ui["time_label"] + " " + result["czas"])
            else:
                self.show_question(state)
                self.next.config(state="normal")
                self.next.pack(side="right")
            if self.position > 0:
                self.back.pack(side="right", padx=(0, 10) if "id" in state else 0)
        except Exception as error:
            messagebox.showerror(self.root.title(), str(error))

    def _is_selected(self, option):
        if self.multi:
            return self.multi[option].get()
        return self.single.get() == option

    def refresh_option_styles(self):
        for option, frame in self.option_frames.items():
            btn = self.option_widgets[option]
            if self._is_selected(option):
                bg, fg, border, bw = "#FDF2F4", "#AE1534", "#AE1534", 2
            else:
                bg, fg, border, bw = "#F7F8FA", "#202633", "#D5D9E0", 1

            frame.config(
                bg=bg,
                highlightbackground=border,
                highlightcolor=border,
                highlightthickness=bw,
            )
            btn.config(
                bg=bg,
                fg=fg,
                activebackground=bg,
                activeforeground=fg,
                selectcolor="#FFFFFF",
            )

    def _set_hover(self, option, hovering):
        if self._is_selected(option):
            return
        frame = self.option_frames[option]
        btn = self.option_widgets[option]
        bg = "#ECEFF3" if hovering else "#F7F8FA"
        border = "#B8BFC9" if hovering else "#D5D9E0"
        frame.config(bg=bg, highlightbackground=border, highlightcolor=border)
        btn.config(bg=bg, activebackground=bg)

    def _click_frame(self, option):
        if self.multi:
            var = self.multi[option]
            var.set(not var.get())
        else:
            self.single.set(option)
        self.refresh_option_styles()

    def show_question(self, state):
        self.label(self.data["pytania"][state["id"]], 14, "bold")
        self.current_id = state["id"]
        saved = ()
        if self.position < len(self.history):
            key, previous = self.history[self.position]
            if key == self.current_id:
                saved = previous

        self.single = tk.StringVar(value=saved[0] if saved and state["typ"] == "single" else "__none__")
        self.multi = {}
        self.option_frames = {}
        self.option_widgets = {}

        for option in state["opcje"]:
            text = self.data["opcje"][option]

            frame = tk.Frame(
                self.body,
                bg="#F7F8FA",
                highlightbackground="#D5D9E0",
                highlightcolor="#D5D9E0",
                highlightthickness=1,
                cursor="hand2",
            )
            frame.pack(fill="x", pady=5)

            if state["typ"] == "single":
                button = tk.Radiobutton(
                    frame,
                    text=text,
                    variable=self.single,
                    value=option,
                    command=self.refresh_option_styles,
                )
            else:
                self.multi[option] = tk.BooleanVar(value=option in saved)
                button = tk.Checkbutton(
                    frame,
                    text=text,
                    variable=self.multi[option],
                    command=self.refresh_option_styles,
                )

            button.config(
                bg="#F7F8FA",
                fg="#202633",
                activebackground="#F7F8FA",
                activeforeground="#202633",
                selectcolor="#FFFFFF",
                anchor="w",
                padx=12,
                pady=10,
                bd=0,
                highlightthickness=0,
                cursor="hand2",
                wraplength=450,
                justify="left",
            )
            button.pack(fill="x", expand=True)

            self.option_frames[option] = frame
            self.option_widgets[option] = button

            frame.bind("<Button-1>", lambda e, opt=option: self._click_frame(opt))
            for widget in (frame, button):
                widget.bind("<Enter>", lambda e, opt=option: self._set_hover(opt, True))
                widget.bind("<Leave>", lambda e, opt=option: self._set_hover(opt, False))

        self.refresh_option_styles()

    def submit(self):
        if self.multi:
            selected = [key for key, var in self.multi.items() if var.get()]
        else:
            val = self.single.get()
            selected = [val] if val and val != "__none__" else []

        if not selected:
            messagebox.showwarning(self.root.title(), self.ui["error_select"])
            return

        self.update_screen(lambda: self.advance(selected))

    def advance(self, selected):
        state = self.engine.answer(selected)
        entry = (self.current_id, tuple(selected))
        if self.position == len(self.history):
            self.history.append(entry)
        elif self.history[self.position] != entry:
            self.history[self.position:] = [entry]
        self.position += 1
        return state

if __name__ == "__main__":
    root = tk.Tk()
    folder = Path(sys.executable if getattr(sys, "frozen", False) else __file__).resolve().parent
    try:
        app = App(root, folder)
    except Exception as error:
        messagebox.showerror("Błąd uruchamiania", str(error))
        root.destroy()
    else:
        root.mainloop()