# PyInstaller recipe: RadbroPet.app on macOS, one RadbroPet file on Linux.
import os, re, sys
from PIL import Image

version = re.search(r'^VERSION = "(.+?)"', open("radbro_pet.py", encoding="utf-8").read(), re.M)[1]
icon = Image.open("sprites/green-open.png").convert("RGBA")
os.makedirs("build", exist_ok=True); icon.resize((512, 512)).save("build/icon.png")

# PySide6 loads these from embedded code, where PyInstaller can't see the imports.
needed = ["__future__", "argparse", "ast", "base64", "collections.abc", "contextlib", "copy", "dataclasses", "dis", "enum",
          "functools", "importlib.resources", "inspect", "io", "keyword", "operator", "pathlib", "re", "shutil", "tempfile",
          "textwrap", "timeit", "traceback", "types", "typing", "zipfile", "zipimport"]
a = Analysis(["radbro_pet.py"], binaries=[("model.so", ".")], datas=[("models/*.rig", "models"), ("quotes.txt", "."), ("characters.txt", "."), ("sprites/LICENSE", "sprites")], hiddenimports=needed,
             excludes=["tkinter", "PIL", "PySide6.QtNetwork", "PySide6.QtQml", "PySide6.QtQuick"])
pyz = PYZ(a.pure)
if sys.platform == "darwin":
    exe = EXE(pyz, a.scripts, exclude_binaries=True, name="RadbroPet", console=False, target_arch="universal2")
    files = COLLECT(exe, a.binaries, a.datas, name="RadbroPet")
    app = BUNDLE(files, name="RadbroPet.app", icon="build/icon.png", bundle_identifier="io.github.dexedrne.radbropet",
                 version=version, info_plist={"LSUIElement": True, "NSHighResolutionCapable": True})
else:
    exe = EXE(pyz, a.scripts, a.binaries, a.datas, name="RadbroPet", console=False)
