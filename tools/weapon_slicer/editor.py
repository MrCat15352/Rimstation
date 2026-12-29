"""Mouse-driven editor for the masks used by the sprite exporter."""

import tkinter as tk
from pathlib import Path
from tkinter import filedialog, messagebox, simpledialog, ttk

from PIL import Image, ImageTk

from .core import ICONS, PRESETS, Project, check_name, frames_for, read_source
from .models import catalog

MODEL_NAMES = {
    "skm": "SKM-24 и CM-24", "skm_inteq": "SKM-44", "skm_pirate": "Chopper",
    "skm_lmg": "SKM-24u", "skm_carbine": "SKM-24v", "skm_inteqsmg": "SKM-44v Mongrel",
    "e80": "E-80", "pistol": "ПМ",
}

VIEWS_RU = {"world": "На полу", "left": "Левая рука", "right": "Правая рука"}
DIRECTIONS_RU = ("Юг", "Север", "Восток", "Запад")
NAMES = {
    "factory": "Приклад", "grip": "Рукоять", "barrel": "Ствол", "bolt": "Затвор",
    "plain": "Магазин", "tube": "Ствол", "slide": "Затвор", "brown": "Накладки",
    "flush": "Магазин", "tail": "Приклад", "egrip": "Рукоять", "control": "Контроллер",
    "cell": "Ячейка", "blue": "Излучатель",
    "skeleton": "Рамочный", "polymer": "Полимерный", "gripAlt": "Рукоять",
    "barrelAlt": "Ствол", "boltAlt": "Затвор", "curved": "Удлинённый", "drum": "Барабан",
    "short": "Прицел", "long": "Оптика", "light": "Фонарь", "lamp": "Фонарь",
    "quiet": "Глушитель", "tubeAlt": "Ствол", "slideAlt": "Затвор", "grey": "Накладки",
    "orange": "Магазин", "tailAlt": "Приклад", "egripAlt": "Рукоять", "controlAlt": "Контроллер",
    "cellAlt": "Ячейка", "red": "Излучатель", "gold": "Излучатель",
    "support": "Опора", "bipod_open": "Сошки", "bipod_shut": "Сошки",
}
COLORS = ("#c6d2de", "#efa34e", "#4cc497", "#69abef", "#e87f96", "#bb8ce7",
          "#f2d466", "#4aced4", "#c2826b")
IMAGE_TYPES = [("Спрайты", "*.dmi *.png"), ("DMI", "*.dmi"), ("PNG", "*.png")]


def choose_model(root, current):
    models = catalog(ICONS)
    if not models:
        raise ValueError("В parts_world.dmi не найдены знакомые модели.")
    dialog = tk.Toplevel(root)
    dialog.title("Оружие из билда")
    dialog.transient(root)
    panel = ttk.Frame(dialog, padding=12)
    panel.pack()
    options = list(models)
    selector = ttk.Combobox(panel, state="readonly", width=38,
                            values=[f"{MODEL_NAMES.get(m, m)}  ·  {m}" for m in options])
    selector.current(options.index(current) if current in models else 0)
    selector.pack(fill="x")
    ttk.Label(panel, text="Состав для редактирования").pack(anchor="w", pady=(12, 4))
    rows = ttk.Frame(panel)
    rows.pack(fill="x")
    rows.columnconfigure(1, weight=1)
    result = []
    fields = []

    def populate(event=None):
        for widget in rows.winfo_children():
            widget.destroy()
        fields.clear()
        for n, (label, ids) in enumerate(models[options[selector.current()]].items()):
            ttk.Label(rows, text=label).grid(row=n, column=0, sticky="w", padx=(0, 12))
            values = [f"{NAMES[key]} · {key}" if key in NAMES else (key or "Без детали") for key in ids]
            combo = ttk.Combobox(rows, state="readonly", values=values, width=27)
            combo.current(0)
            combo.grid(row=n, column=1, sticky="ew", pady=2)
            fields.append((ids, combo))

    def confirm(event=None):
        result.append((options[selector.current()], [ids[field.current()] for ids, field in fields]))
        dialog.destroy()

    selector.bind("<<ComboboxSelected>>", populate)
    populate()
    ttk.Label(panel, text="Экспорт создаст копии атласов в новой папке.").pack(anchor="w", pady=8)
    ttk.Button(panel, text="Открыть", command=confirm).pack(side="right")
    ttk.Button(panel, text="Отмена", command=dialog.destroy).pack(side="right", padx=6)
    dialog.bind("<Escape>", lambda event: dialog.destroy())
    dialog.grab_set()
    root.wait_window(dialog)
    return result[0] if result else None


def choose_state(root, states):
    if len(states) == 1:
        return states[0]
    dialog = tk.Toplevel(root)
    dialog.title("Выберите состояние DMI")
    dialog.transient(root)
    result = []
    search = ttk.Entry(dialog)
    search.pack(fill="x", padx=8, pady=8)
    options = tk.Listbox(dialog, width=55, height=16, exportselection=False)
    scroll = ttk.Scrollbar(dialog, command=options.yview)
    options.configure(yscrollcommand=scroll.set)
    shown = []

    def refresh(event=None):
        shown[:] = [state for state in states if search.get().lower() in (state.name or "").lower()]
        options.delete(0, "end")
        for state in shown:
            options.insert("end", f"{state.name or '(без имени)'}    {state.dirs} напр. × {state.framecount} кадр.")
        if shown:
            options.selection_set(0)

    def select(event=None):
        if options.curselection():
            result.append(shown[options.curselection()[0]])
            dialog.destroy()

    ttk.Button(dialog, text="Открыть", command=select).pack(side="bottom", pady=8)
    scroll.pack(side="right", fill="y")
    options.pack(fill="both", expand=True, padx=(8, 0))
    options.bind("<Double-Button-1>", select)
    dialog.bind("<Return>", select)
    dialog.bind("<Escape>", lambda event: dialog.destroy())
    search.bind("<KeyRelease>", refresh)
    search.focus_set()
    refresh()
    dialog.grab_set()
    root.wait_window(dialog)
    return result[0] if result else None


def render(image, scale):
    """Scale only the display, never the stored pixels."""
    background = Image.new("RGBA", image.size, "#8191a0")
    background.alpha_composite(image)
    return ImageTk.PhotoImage(background.resize(
        (image.width * scale, image.height * scale), Image.Resampling.NEAREST))


class Editor:
    def __init__(self, root, project):
        self.root = root
        root.title("Rimstation · Нарезка спрайтов")
        root.geometry("1110x690")
        root.minsize(960, 640)
        root.protocol("WM_DELETE_WINDOW", self.close)
        root.report_callback_exception = self.error
        self.preset = tk.StringVar(value="skm")
        self.model = tk.StringVar()
        self.tool = tk.StringVar(value="rect")
        self.show_mask = tk.BooleanVar(value=True)
        self.grid = tk.BooleanVar(value=True)
        self.view_name = tk.StringVar()
        self.dir_name = tk.StringVar()
        self.mode = None
        self.dirty = False
        self.frame = None

        def bar():
            row = ttk.Frame(root)
            row.pack(fill="x", padx=8, pady=4)
            return row

        files = bar()
        self.button(files, "Оружие из билда…", self.open_game)
        self.button(files, "Открыть PNG / DMI", lambda: self.import_view("world"))
        self.flat_only = [
            self.button(files, "+ Левая рука", lambda: self.import_view("left")),
            self.button(files, "+ Правая рука", lambda: self.import_view("right")),
        ]
        self.button(files, "Экспорт DMI", self.export, "right")
        self.button(files, "Сохранить проект", self.save, "right")
        self.button(files, "Открыть проект", self.load, "right")

        models = bar()
        ttk.Label(models, text="ID модели").pack(side="left")
        self.entry = ttk.Entry(models, width=22, textvariable=self.model)
        self.entry.pack(side="left", padx=6)
        ttk.Label(models, text="Шаблон").pack(side="left", padx=(10, 0))
        ttk.Combobox(models, state="readonly", width=9, values=list(PRESETS),
                     textvariable=self.preset).pack(side="left", padx=5)
        self.flat_only.append(self.button(models, "Наложить разметку", self.transfer))
        self.button(models, "Открыть пример", self.example)
        self.button(models, "Повторить", lambda: self.history(self.redo, self.undo), "right")
        self.button(models, "Отменить", lambda: self.history(self.undo, self.redo), "right")
        ttk.Separator(root).pack(fill="x", padx=8, pady=4)

        selection = bar()
        self.views = ttk.Combobox(selection, textvariable=self.view_name, width=14, state="readonly")
        self.views.pack(side="left")
        self.views.bind("<<ComboboxSelected>>", lambda event: self.select_view(0))
        self.direction = ttk.Combobox(selection, textvariable=self.dir_name, width=9, state="readonly")
        self.direction.pack(side="left", padx=5)
        self.direction.bind("<<ComboboxSelected>>", lambda event: self.select_view(self.direction.current()))
        for text, value in (("Прямоугольник", "rect"), ("Кисть", "brush")):
            ttk.Radiobutton(selection, text=text, variable=self.tool, value=value).pack(side="left", padx=5)
        self.move_tool = ttk.Radiobutton(selection, text="Сдвиг", variable=self.tool,
                                         value="move", command=self.focus_canvas)
        self.move_tool.pack(side="left", padx=5)
        self.move_bar = ttk.Frame(selection)
        self.move_bar.pack(side="left", padx=3)
        self.arrows = {"Left": (-1, 0), "Up": (0, -1), "Down": (0, 1), "Right": (1, 0)}
        for label, delta in zip("←↑↓→", self.arrows.values()):
            ttk.Button(self.move_bar, text=label, width=3,
                       command=lambda step=delta: self.nudge(*step)).pack(side="left")
        ttk.Button(self.move_bar, text="На место", command=self.reset_offset).pack(side="left", padx=3)
        for text, flag in (("Цвета слоёв", self.show_mask), ("Сетка", self.grid)):
            ttk.Checkbutton(selection, text=text, variable=flag, command=self.draw).pack(side="left", padx=5)

        self.hint = ttk.Label(root)
        self.hint.pack(side="bottom", pady=6)
        self.info = ttk.Label(root, anchor="w")
        self.info.pack(side="bottom", fill="x", padx=8, pady=3)
        work = ttk.Frame(root)
        work.pack(fill="both", expand=True, padx=8, pady=4)
        layers = ttk.Frame(work)
        layers.pack(side="left", fill="y", padx=(0, 8))
        ttk.Label(layers, text="Слои").pack(anchor="w", pady=(0, 5))
        self.listbox = tk.Listbox(layers, width=23, exportselection=False, activestyle="none",
                                  font=("Segoe UI", 10), selectbackground="#305984")
        self.listbox.pack(fill="y", expand=True)
        self.listbox.bind("<<ListboxSelect>>", lambda event: self.draw())
        ttk.Button(layers, text="+ Деталь", command=self.add).pack(fill="x", pady=4)
        self.rename_button = ttk.Button(layers, text="Изменить ID", command=self.rename)
        self.rename_button.pack(fill="x")
        side = ttk.Frame(work, width=205)
        side.pack(side="right", fill="y", padx=(8, 0))
        self.previews = []
        for title in ("Сборка", "Выбранный слой", "Без этого слоя"):
            ttk.Label(side, text=title).pack(anchor="w", pady=3)
            preview = tk.Label(side, bg="#303942", width=192, height=128, borderwidth=0)
            preview.pack(fill="x", expand=True)
            self.previews.append(preview)
        self.canvas = tk.Canvas(work, background="#303942", highlightthickness=0)
        self.canvas.pack(fill="both", expand=True)
        self.canvas.bind("<Configure>", lambda event: self.draw())
        for number in (1, 3):
            self.canvas.bind(f"<Button-{number}>", self.start)
            self.canvas.bind(f"<B{number}-Motion>", self.drag)
            self.canvas.bind(f"<ButtonRelease-{number}>", self.end)
        for direction in self.arrows:
            self.canvas.bind(f"<{direction}>", self.arrow)
            self.listbox.bind(f"<{direction}>", self.arrow)
        root.bind("<Control-z>", lambda e: self.history(self.undo, self.redo))
        root.bind("<Control-y>", lambda e: self.history(self.redo, self.undo))
        root.bind("<Control-s>", lambda e: self.save())
        self.model.trace_add("write", lambda *_: self.changed())
        self.tool.trace_add("write", lambda *_: self.update_hint())
        self.replace(project)

    @staticmethod
    def button(parent, label, action, side="left"):
        button = ttk.Button(parent, text=label, command=action)
        button.pack(side=side, padx=2)
        return button

    def error(self, kind, value, trace):
        messagebox.showerror("Не удалось выполнить действие", str(value) or kind.__name__, parent=self.root)

    def changed(self):
        self.dirty = True

    def update_hint(self):
        action = ("ЛКМ — перетащить слой.   Стрелки — сдвиг на 1 пиксель."
                  if self.tool.get() == "move" else "ЛКМ — назначить область.   ПКМ — вернуть корпусу.")
        self.hint.configure(text=action + "   Shift + ЛКМ — выбрать слой.   Ctrl+Z / Ctrl+Y — отменить / повторить.")

    def discard(self):
        return not self.dirty or messagebox.askyesno(
            "Есть изменения", "Продолжить без сохранения текущей разметки?", parent=self.root)

    def close(self):
        if self.discard():
            self.root.destroy()

    def replace(self, project):
        self.project = project
        self.model.set(project.model)
        layered = bool(project.original_count)
        self.tool.set("rect")
        self.move_tool.configure(state="normal" if layered else "disabled")
        self.entry.configure(state="readonly" if layered else "normal")
        for button in self.flat_only:
            button.configure(state="disabled" if layered else "normal")
        suffix = f" · {MODEL_NAMES.get(project.model, project.model)} из билда" if layered else ""
        self.root.title("Rimstation · Нарезка спрайтов" + suffix)
        for preset, layers in PRESETS.items():
            if tuple(project.layers) == layers or project.model == preset:
                self.preset.set(preset)
                break
        self.undo, self.redo = [], []
        self.dirty = False
        self.update_layers(1 if project.layers else 0)
        self.update_views("world")

    def update_layers(self, selected):
        self.listbox.delete(0, "end")
        self.listbox.insert("end", "Корпус")
        for i, name in enumerate(self.project.layers, 1):
            self.listbox.insert("end", f"{NAMES[name]} · {name}" if name in NAMES else name)
            self.listbox.itemconfigure(i, background=COLORS[i % len(COLORS)], foreground="#111111")
        self.listbox.selection_set(selected)
        self.listbox.see(selected)

    @property
    def selected(self):
        indices = self.listbox.curselection()
        return indices[0] if indices else 0

    def update_views(self, view):
        self.views["values"] = [VIEWS_RU[key] for key in self.project.views]
        self.view_name.set(VIEWS_RU[view])
        self.select_view(0)

    def select_view(self, index):
        self.mode = None
        self.view = list(self.project.views)[self.views.current()]
        frames = self.project.views[self.view]
        self.direction["values"] = DIRECTIONS_RU if len(frames) == 4 else ("Мир",)
        self.direction.current(index)
        self.frame = frames[index]
        if self.tool.get() == "move":
            self.canvas.focus_set()
        self.draw()

    def import_view(self, view):
        name = filedialog.askopenfilename(title=VIEWS_RU[view], initialdir=ICONS, filetypes=IMAGE_TYPES)
        if not name:
            return
        state = choose_state(self.root, read_source(Path(name)))
        if not state:
            return
        frames = frames_for(state, view)
        if view == "world":
            if self.discard():
                try:
                    model = check_name(state.name)
                except ValueError:
                    model = "new_model"
                self.replace(Project(model, [], {"world": frames}))
                self.dirty = True
            return
        if view in self.project.views and not messagebox.askyesno(
                VIEWS_RU[view], "Заменить этот вид вместе с его разметкой?"):
            return
        self.project.views[view] = frames
        self.undo.clear()
        self.redo.clear()
        self.dirty = True
        self.update_views(view)

    def example(self):
        if self.discard():
            self.replace(Project.example(self.preset.get()))

    def open_game(self):
        selection = choose_model(self.root, self.project.model.removesuffix("_demo"))
        if selection and self.discard():
            self.replace(Project.from_game(*selection))
            for i in range(len(self.project.layers), 0, -1):
                if self.project.layers[i-1] in ("lamp", "light", "quiet", "long", "short"):
                    self.update_layers(i)
                    self.tool.set("move")
                    self.focus_canvas()
                    break

    def focus_canvas(self):
        self.canvas.focus_set()
        self.draw()

    def arrow(self, event):
        if self.tool.get() == "move":
            self.nudge(*self.arrows[event.keysym])
            return "break"

    def reset_offset(self):
        dx, dy = self.frame.offsets.get(self.selected, (0, 0))
        self.nudge(-dx, -dy)

    def nudge(self, dx, dy):
        if self.mode or (not dx and not dy):
            return
        self.tool.set("move")
        self.canvas.focus_set()
        try:
            shifted = self.frame.shifted(self.selected, dx, dy)
        except ValueError as error:
            self.info.configure(text=str(error))
            return
        self.record()
        self.set_frame(shifted)

    def set_frame(self, frame):
        self.project.views[self.view][self.direction.current()] = frame
        self.frame = frame
        self.draw()

    def snapshot(self):
        views = {key: [f.snapshot() for f in frames] for key, frames in self.project.views.items()}
        return (self.view, self.direction.current(), self.selected, self.project.layers.copy(), views)

    def record(self):
        self.undo.append(self.snapshot())
        self.undo = self.undo[-100:]
        self.redo.clear()
        self.dirty = True

    def history(self, source, target):
        if not source or self.mode or self.root.focus_get() is self.entry:
            return
        target.append(self.snapshot())
        view, direction, selected, self.project.layers, self.project.views = source.pop()
        self.update_layers(selected)
        self.view_name.set(VIEWS_RU[view])
        self.select_view(direction)
        self.dirty = True

    def transfer(self):
        if self.project.layers and not messagebox.askyesno(
                "Шаблон", "Заменить разметку всех загруженных видов? Пиксели исходника сохранятся."):
            return
        self.record()
        preset = self.preset.get()
        self.project.apply_template(preset)
        self.update_layers(self.project.layers.index(PRESETS[preset][0]) + 1)
        self.draw()

    def new_id(self, old=""):
        name = simpledialog.askstring("Деталь", "ID варианта из профиля, без имени модели",
                                      initialvalue=old, parent=self.root)
        if name is None:
            return
        check_name(name)
        if any(key.lower() == name.lower() and key != old for key in self.project.layers):
            raise ValueError("Такой слой уже есть.")
        return name

    def add(self):
        if len(self.project.layers) >= 255:
            raise ValueError("Лимит в 255 деталей исчерпан.")
        name = self.new_id()
        if name:
            self.record()
            self.project.layers.append(name)
            self.tool.set("rect")
            self.update_layers(len(self.project.layers))
            self.draw()

    def rename(self):
        if self.selected < self.project.original_count:
            raise ValueError("ID исходных слоёв связаны с кодом игры.")
        if not self.selected:
            raise ValueError("Имя корпуса задаётся в поле «ID модели».")
        name = self.new_id(self.project.layers[self.selected-1])
        if name:
            self.record()
            self.project.layers[self.selected-1] = name
            self.update_layers(self.selected)
            self.draw()

    def load(self):
        name = filedialog.askopenfilename(filetypes=[("Проект нарезки", "*.json")])
        if name and self.discard():
            self.replace(Project.load(Path(name)))

    def save(self):
        self.project.model = check_name(self.model.get())
        name = filedialog.asksaveasfilename(initialfile=self.project.model + ".json",
                                             defaultextension=".json", filetypes=[("Проект", "*.json")])
        if name:
            if Path(name).suffix.lower() != ".json":
                raise ValueError("Сохраните проект с расширением .json.")
            self.project.save(Path(name))
            self.dirty = False
            self.info.configure(text=f"Проект сохранён в {name}")

    def export(self):
        self.project.model = check_name(self.model.get())
        parent = filedialog.askdirectory(title="Куда поместить новую папку с нарезкой?")
        if not parent:
            return
        folder = Path(parent) / self.project.model
        i = 1
        while folder.exists():
            i += 1
            folder = Path(parent) / f"{self.project.model}_{i}"
        warnings = self.project.export(folder)
        self.dirty = False
        message = f"Проверено кадров — {sum(map(len, self.project.views.values()))}.\n{folder}"
        if self.project.original_count:
            message += "\nСохранены полные копии атласов. Исходники билда не изменены."
            if len(self.project.layers) >= self.project.original_count:
                message += "\nДля новой области добавьте её ID в профиль оружия."
        if warnings:
            message += "\n\n" + "\n".join(warnings[:10])
        messagebox.showinfo("Экспорт завершён", message, parent=self.root)

    def point(self, event):
        x = (event.x - self.x0) // self.zoom
        y = (event.y - self.y0) // self.zoom
        w, h = self.frame.source.size
        return max(0, min(w-1, x)), max(0, min(h-1, y))

    def start(self, event):
        if not (self.x0 <= event.x < self.x0 + self.frame.source.width*self.zoom and
                self.y0 <= event.y < self.y0 + self.frame.source.height*self.zoom):
            return
        self.canvas.focus_set()
        if event.num == 1 and event.state & 1:
            self.update_layers(self.frame.mask.getpixel(self.point(event)))
            self.draw()
            return
        self.origin = self.point(event)
        if self.tool.get() == "move":
            if event.num != 1:
                return
            self.mode = "move"
            self.moving = self.frame
            self.moved = False
            return
        self.record()
        self.mode = self.tool.get()
        self.ink = 0 if event.num == 3 else self.selected
        self.before = self.frame.mask.copy()
        self.drag(event)

    def drag(self, event):
        if not self.mode:
            return
        end = self.point(event)
        if self.mode == "move":
            dx, dy = end[0] - self.origin[0], end[1] - self.origin[1]
            try:
                shifted = self.moving.shifted(self.selected, dx, dy)
            except ValueError as error:
                self.info.configure(text=str(error))
                return
            if not self.moved and (dx or dy):
                self.record()
                self.moved = True
            self.set_frame(shifted)
            return
        if self.mode == "rect":
            self.frame.mask = self.before.copy()
        self.frame.assign(self.origin, end, self.ink, self.mode == "rect")
        if self.mode == "brush":
            self.origin = end
        self.draw()

    def end(self, event):
        self.drag(event)
        self.mode = None

    def draw(self):
        if self.frame is None:
            return
        source = self.frame.source
        mask = self.frame.mask
        can_rename = self.selected >= max(1, self.project.original_count)
        self.rename_button.configure(state="normal" if can_rename else "disabled")
        for button in self.move_bar.winfo_children():
            button.configure(state="normal" if self.selected and self.project.original_count else "disabled")
        layer = self.frame.layer(self.selected)
        image = source.copy()
        if self.show_mask.get():
            for i in range(1, len(self.project.layers)+1):
                tint = Image.new("RGBA", source.size, COLORS[i % len(COLORS)])
                image.paste(tint, mask=mask.point([150 if x == i else 0 for x in range(256)]))
        w, h = source.size
        cw, ch = self.canvas.winfo_width(), self.canvas.winfo_height()
        z = self.zoom = max(1, min((cw-4)//w, (ch-4)//h))
        x = self.x0 = (cw-w*z)//2
        y = self.y0 = (ch-h*z)//2
        self.photo = render(image, z)
        self.canvas.delete("all")
        self.canvas.create_image(x, y, anchor="nw", image=self.photo)
        if self.grid.get() and z >= 7:
            for px in range(x, x+w*z+1, z):
                self.canvas.create_line(px, y, px, y+h*z, fill="#566574", stipple="gray50")
            for py in range(y, y+h*z+1, z):
                self.canvas.create_line(x, py, x+w*z, py, fill="#566574", stipple="gray50")
        for label, part in zip(self.previews, (source, layer, self.frame.layer(self.selected, True))):
            label.image = render(part, 4)
            label.configure(image=label.image)
        count = sum(a > 0 for a in layer.getchannel("A").tobytes())
        if not self.project.layers:
            self.info.configure(text="Нажмите «+ Деталь» и выделите новую область.")
            return
        if self.project.original_count:
            changed = sum(a != b for a, b in zip(mask.tobytes(), self.frame.initial_mask.tobytes()))
            dx, dy = self.frame.offsets.get(self.selected, (0, 0))
            self.info.configure(text=f"{w}×{h}    Масштаб ×{z}    Пикселей в слое — {count}"
                                     f"    Сдвиг X {dx:+d}    Y {dy:+d}    Переназначено после сдвига — {changed}")
            return
        self.info.configure(text=f"{w}×{h}    Масштаб ×{z}    Пикселей в слое — {count}"
                                 f"    Загружено видов — {len(self.project.views)} из 3")


def run(project):
    root = tk.Tk()
    Editor(root, project)
    root.mainloop()
