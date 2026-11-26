@echo off
echo ============================================
echo  Conversor MP3 para OGG - Escape UTFPR
echo ============================================
echo.

REM Verifica se ffmpeg está instalado
where ffmpeg >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] ffmpeg nao encontrado!
    echo.
    echo Baixe e instale o ffmpeg:
    echo   https://github.com/BtbN/FFmpeg-Builds/releases
    echo   (baixe ffmpeg-master-latest-win64-gpl.zip)
    echo   Extraia e adicione a pasta bin ao PATH do sistema.
    echo.
    echo Alternativa online (sem instalar nada):
    echo   https://cloudconvert.com/mp3-to-ogg
    echo.
    pause
    exit /b 1
)

echo ffmpeg encontrado! Iniciando conversao...
echo.

set SRC=..\ESCAPE_ROOM\assets\sons
set DST=assets\sons

REM Converte os MP3 para OGG
for %%f in ("%SRC%\*.mp3") do (
    echo Convertendo: %%~nxf  -^>  %%~nf.ogg
    ffmpeg -y -i "%%f" -c:a libvorbis -q:a 5 "%DST%\%%~nf.ogg"
    if %errorlevel% equ 0 (
        echo   [OK] %%~nf.ogg criado com sucesso
    ) else (
        echo   [ERRO] Falha ao converter %%~nxf
    )
)

REM Copia os WAV direto (ja sao suportados nativamente)
echo.
echo Copiando arquivos WAV...
for %%f in ("%SRC%\*.wav") do (
    copy "%%f" "%DST%\%%~nxf" >nul
    echo   [OK] %%~nxf copiado
)

echo.
echo ============================================
echo  Conversao concluida!
echo  Arquivos OGG salvos em: %DST%
echo ============================================
pause
