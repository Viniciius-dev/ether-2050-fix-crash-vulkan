@echo off
setlocal EnableDelayedExpansion
title Ether 2050 - Remover correcao (Direct3D 12)

set "GAME_DIR=%LOCALAPPDATA%\Programs\Ether 2050\game"

echo ==============================================
echo   Ether 2050 - Remover correcao
echo ==============================================
echo.

if exist "!GAME_DIR!\Ether2050.exe" (
    echo Jogo encontrado em:
    echo   !GAME_DIR!
) else (
    echo Nao encontrei o jogo na pasta padrao:
    echo   !GAME_DIR!
    echo.
    echo Cole o caminho da pasta "game" onde fica o Ether2050.exe
    set /p "GAME_DIR=Caminho: "
    set "GAME_DIR=!GAME_DIR:"=!"
    if "!GAME_DIR:~-1!"=="\" set "GAME_DIR=!GAME_DIR:~0,-1!"
)

if not exist "!GAME_DIR!\Ether2050.exe" (
    echo.
    echo [ERRO] Ether2050.exe nao encontrado em:
    echo        !GAME_DIR!
    echo.
    pause
    exit /b 1
)

echo.
if not exist "!GAME_DIR!\override.cfg" (
    echo [AVISO] Nenhum override.cfg encontrado. A correcao ja nao esta instalada.
    echo.
    pause
    exit /b 0
)

del /F /Q "!GAME_DIR!\override.cfg"

if exist "!GAME_DIR!\override.cfg" (
    echo [ERRO] Nao foi possivel remover o arquivo. Tente executar como administrador.
    echo.
    pause
    exit /b 1
)

echo [OK] Correcao removida com sucesso
echo O jogo voltara a usar o driver grafico padrao.
echo.
pause
endlocal
exit /b 0
