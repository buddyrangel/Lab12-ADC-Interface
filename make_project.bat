@echo off

REM //////////////////////////////////////////////////////////////
REM Lab 12 - Vivado Project Recreation
REM Original project files provided by the instructor.
REM Updated the Vivado environment path for version 2025.2.
REM Project created using the Windows command-line interface. -ER
REM //////////////////////////////////////////////////////////////

call "F:\AMD_Adaptive\2025.2\Vivado\settings64.bat"

if errorlevel 1 (
    echo ERROR: Vivado environment setup failed.
    exit /b 1
)

vivado -nolog -nojournal -mode batch -source make_project.tcl

if errorlevel 1 (
    echo ERROR: Vivado project creation failed.
    exit /b 1
)

echo Lab 12 Vivado project creation completed successfully.

