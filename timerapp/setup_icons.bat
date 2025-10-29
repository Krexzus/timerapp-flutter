@echo off
echo.
echo ================================================
echo   CONFIGURACION DE ICONOS Y SPLASH SCREEN
echo ================================================
echo.

REM Verificar que existen los archivos de icono
if not exist "assets\icons\app_icon.png" (
    echo [ERROR] No se encontro assets\icons\app_icon.png
    echo.
    echo Por favor:
    echo 1. Ve a https://www.flaticon.com
    echo 2. Busca "smartphone chat" o "phone message"
    echo 3. Descarga un icono en formato PNG (512x512)
    echo 4. Guardalo como: assets\icons\app_icon.png
    echo 5. Ejecuta este script nuevamente
    echo.
    pause
    exit /b 1
)

if not exist "assets\icons\splash_icon.png" (
    echo [ERROR] No se encontro assets\icons\splash_icon.png
    echo.
    echo Por favor:
    echo 1. Copia app_icon.png como splash_icon.png
    echo 2. O descarga otro icono desde flaticon.com
    echo 3. Guardalo como: assets\icons\splash_icon.png
    echo 4. Ejecuta este script nuevamente
    echo.
    pause
    exit /b 1
)

echo [OK] Archivos de icono encontrados
echo.
echo ================================================
echo   PASO 1: Instalando dependencias...
echo ================================================
echo.

call flutter pub get

if %errorlevel% neq 0 (
    echo [ERROR] Fallo al instalar dependencias
    pause
    exit /b 1
)

echo.
echo ================================================
echo   PASO 2: Generando iconos de la app...
echo ================================================
echo.

call dart run flutter_launcher_icons

if %errorlevel% neq 0 (
    echo [ERROR] Fallo al generar iconos
    pause
    exit /b 1
)

echo.
echo ================================================
echo   PASO 3: Generando splash screen...
echo ================================================
echo.

call dart run flutter_native_splash:create

if %errorlevel% neq 0 (
    echo [ERROR] Fallo al generar splash screen
    pause
    exit /b 1
)

echo.
echo ================================================
echo   CONFIGURACION COMPLETADA CON EXITO!
echo ================================================
echo.
echo Los iconos y el splash screen han sido generados.
echo.
echo Para ver los cambios:
echo 1. Ejecuta: flutter run
echo 2. Los nuevos iconos apareceran en Android e iOS
echo 3. El splash screen naranja se mostrara al iniciar la app
echo.
echo ================================================
echo.
pause
