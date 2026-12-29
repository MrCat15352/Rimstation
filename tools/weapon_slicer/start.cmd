@echo off
setlocal
pushd "%~dp0..\.." || exit /b 1
python -m tools.weapon_slicer
if errorlevel 1 (
    echo Check Python, tkinter and Pillow. See tools\weapon_slicer\README.md.
    pause
)
popd
