@echo off
setlocal

REM //////////////////////////////////////////////////////////////
REM Lab 12 - Vivado Project Recreation
REM Original project files provided by the instructor.
REM Updated for use with AMD Vivado 2025.2.
REM //////////////////////////////////////////////////////////////

REM Use Vivado from the configured environment.
where vivado >nul 2>&1

if errorlevel 1 (
    echo ERROR: Vivado was not found in PATH.
    echo Initialize the Vivado 2025.2 environment before running.
    exit /b 1
)

REM Generate the project using the instructor-provided Tcl script.
vivado -nolog -nojournal -mode batch -source make_project.tcl

if errorlevel 1 (
    echo ERROR: Vivado project creation failed.
    exit /b 1
)

echo Lab 12 Vivado project creation completed successfully.
endlocal

