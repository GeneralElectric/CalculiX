@echo off
rem #####################################################################################
rem Name:          unsetFileAssociations.bat
rem Description:   Removes CalculiX-specific Windows file type, associations and icons
rem Author:        Cesare Guardino
rem Last modified: 29 November 2026
rem 
rem Copyright (C) 2016 General Electric Company
rem Copyright (C) 2022-2026 Cesare Guardino
rem #####################################################################################

ftype CALCULIX=
assoc .fbd=
rem assoc .foam=
assoc .frd=
assoc .inp=
assoc .stl=
assoc .stp=
pause
