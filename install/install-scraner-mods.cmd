@echo off
rem Scraner pack for Horizon: adds the pack's native mods to the Scraner instance and builds them.
rem
rem It only runs the Horizon launcher's own commands, the same as Mods > Add from GitHub and
rem Mods > Build in its window:
rem   horizon-launcher instance import <zip>         (only if the instance isn't there yet)
rem   horizon-launcher mods add-github <link> --instance <instance> --trust-native-code
rem   horizon-launcher native-build --instance <instance> --trust-native-code
rem
rem Usage: double-click it, or: install-scraner-mods.cmd [instance name]
rem Set SCRANER_DRY_RUN=1 to print the commands instead of running them.
setlocal EnableExtensions EnableDelayedExpansion
title Scraner pack: native mods

set "INSTANCE=Scraner-Horizon-12-04"
if not "%~1"=="" set "INSTANCE=%~1"
set "ZIP=%~dp0Scraner-Horizon-12-04.zip"
set "RUN="
if "%SCRANER_DRY_RUN%"=="1" set "RUN=call :dry"

echo Scraner pack for Horizon: native mods
echo ======================================
echo.

rem --- The launcher ---------------------------------------------------------------------------
set "LAUNCHER=%LOCALAPPDATA%\Programs\Horizon Launcher\horizon-launcher.exe"
if not exist "%LAUNCHER%" (
    set "LAUNCHER="
    for /f "delims=" %%L in ('where horizon-launcher 2^>nul') do if not defined LAUNCHER set "LAUNCHER=%%L"
)
if not defined LAUNCHER (
    echo Can't find the Horizon launcher. Install it first, or run this from a folder where
    echo "horizon-launcher" works.
    goto :end
)
echo Launcher: %LAUNCHER%

rem The launcher's window and these commands both write its settings: one at a time.
if "%SCRANER_DRY_RUN%"=="1" goto :running_ok
tasklist /fi "imagename eq horizon-launcher.exe" 2>nul | find /i "horizon-launcher.exe" >nul
if not errorlevel 1 (
    echo.
    echo Close the Horizon launcher ^(and the game^) first, then run this again.
    goto :end
)
:running_ok

rem --- The instance ---------------------------------------------------------------------------
"%LAUNCHER%" instance list 2>nul | find /i "%INSTANCE% (" >nul
if errorlevel 1 (
    if exist "%ZIP%" (
        echo.
        echo There's no instance "%INSTANCE%" yet. I can import it from
        echo   !ZIP!
        choice /c YN /m "Import it now"
        if errorlevel 2 goto :end
        %RUN% "%LAUNCHER%" instance import "%ZIP%"
        if errorlevel 1 (
            echo The import failed: see the lines above.
            goto :end
        )
    ) else (
        echo.
        echo There's no instance "%INSTANCE%". Drag Scraner-Horizon-12-04.zip onto the launcher
        echo first, or put the zip next to this file, then run this again.
        goto :end
    )
)
echo Instance: %INSTANCE%
echo.

rem --- Ask once -------------------------------------------------------------------------------
echo These are NATIVE mods: compiled Rust that runs with your rights, not reviewed by the
echo Horizon team. Each one's source is on its GitHub page. Going on turns on "allow native
echo mods" in the launcher (you can turn it off again in its Settings, Storage).
echo.
choice /c YN /m "Go on"
if errorlevel 2 goto :end
echo.

rem --- Pick and install -----------------------------------------------------------------------
set /a DONE=0, FAILED=0
for %%M in (
    "Customizable Player Models (J model, K others, G gestures)|https://github.com/Zeropainter2386/cpm-horizon"
    "Mouse Tweaks (inventory drags and wheel)|https://github.com/Zeropainter2386/mousetweaks-horizon"
    "Zoomify (C zoom, F6 cinematic zoom)|https://github.com/Zeropainter2386/zoomify-horizon"
    "World Map (M map, N minimap)|https://github.com/Zeropainter2386/worldmap-horizon"
    "Voice Chat (Caps Lock talk, V menu, U mute, Y off/on)|https://github.com/Zeropainter2386/horizon-voice-chat"
) do (
    for /f "tokens=1,2 delims=|" %%A in (%%M) do (
        choice /c YN /m "Install %%A"
        if errorlevel 2 (
            echo   skipped
        ) else (
            %RUN% "%LAUNCHER%" mods add-github "%%B" --instance "%INSTANCE%" --trust-native-code
            if errorlevel 1 (
                echo   FAILED: %%B
                set /a FAILED+=1
            ) else (
                set /a DONE+=1
            )
        )
        echo.
    )
)

if %DONE%==0 (
    echo Nothing installed, so nothing to build.
    goto :end
)

rem --- Build ----------------------------------------------------------------------------------
echo Building the native mods for "%INSTANCE%". The first build can take several minutes.
%RUN% "%LAUNCHER%" native-build --instance "%INSTANCE%" --trust-native-code
if errorlevel 1 (
    echo.
    echo The build failed: see the lines above. You can also open the launcher and press
    echo Mods ^> Build there.
    goto :end
)
echo.
echo Done: %DONE% mod^(s^) installed and built, %FAILED% failed.
echo Open the launcher, select "%INSTANCE%" and press Play.
echo To update them later, run this file again: it installs each mod's latest release.

:end
echo.
pause
endlocal
exit /b

:dry
echo [dry run] %*
exit /b 0
