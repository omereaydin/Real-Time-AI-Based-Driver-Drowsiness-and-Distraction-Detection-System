@echo off
setlocal EnableExtensions EnableDelayedExpansion

cd /d "%~dp0"

set "CAMERA_INDEX=0"
set "CAMERA_BACKEND=msmf"
if not "%~1"=="" (
    if /i "%~1"=="-w" (
        set "CAMERA_INDEX=%~2"
        if not "%~3"=="" set "CAMERA_BACKEND=%~3"
    ) else if /i "%~1"=="--webcam" (
        set "CAMERA_INDEX=%~2"
        if not "%~3"=="" set "CAMERA_BACKEND=%~3"
    ) else (
        set "CAMERA_INDEX=%~1"
        if not "%~2"=="" set "CAMERA_BACKEND=%~2"
    )
)

if "%CAMERA_INDEX%"=="" set "CAMERA_INDEX=0"
echo %CAMERA_INDEX% | findstr /i "^http:// ^https:// rtsp://" >nul
if not errorlevel 1 set "CAMERA_BACKEND=any"

if /i "%CAMERA_INDEX%"=="scan" (
    set "RUN_SCAN=1"
) else (
    set "RUN_SCAN=0"
)

set "PYTHON_EXE="
where py >nul 2>nul
if not errorlevel 1 (
    py -3.12 -c "import sys" >nul 2>nul
    if not errorlevel 1 set "PYTHON_EXE=py -3.12"

    if "!PYTHON_EXE!"=="" (
        py -3.11 -c "import sys" >nul 2>nul
        if not errorlevel 1 set "PYTHON_EXE=py -3.11"
    )

    if "!PYTHON_EXE!"=="" (
        py -3.10 -c "import sys" >nul 2>nul
        if not errorlevel 1 set "PYTHON_EXE=py -3.10"
    )
)

if "%PYTHON_EXE%"=="" (
    where python >nul 2>nul
    if not errorlevel 1 (
        for /f "tokens=2 delims= " %%V in ('python --version 2^>^&1') do set "PY_VER=%%V"
        echo !PY_VER! | findstr /r "^3\.1[012]\." >nul
        if not errorlevel 1 set "PYTHON_EXE=python"
    )
)

if "%PYTHON_EXE%"=="" (
    echo [WARNING] Uyumlu Python bulunamadi. Python 3.10, 3.11 veya 3.12 gerekiyor.
    echo [WARNING] Python 3.14 bu projedeki paketlerle uyumlu degil.

    where winget >nul 2>nul
    if not errorlevel 1 (
        echo [INFO] Python 3.12 winget ile kuruluyor...
        winget install -e --id Python.Python.3.12 --accept-source-agreements --accept-package-agreements
    ) else (
        echo [INFO] winget bulunamadi. Python 3.12 installer dogrudan indiriliyor...
        if not exist ".downloads" mkdir ".downloads"
        powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.12.10/python-3.12.10-amd64.exe' -OutFile '.downloads\python-3.12.10-amd64.exe'"
        if errorlevel 1 (
            echo [ERROR] Python 3.12 installer indirilemedi.
            echo [ERROR] Elle kurun: https://www.python.org/downloads/release/python-31210/
            exit /b 1
        )

        echo [INFO] Python 3.12 sessiz kurulum baslatiliyor...
        ".downloads\python-3.12.10-amd64.exe" /quiet InstallAllUsers=0 PrependPath=1 Include_launcher=1 Include_pip=1 Include_test=0 SimpleInstall=1
    )

    if exist "%LocalAppData%\Programs\Python\Python312\python.exe" (
        set "PYTHON_EXE=%LocalAppData%\Programs\Python\Python312\python.exe"
    ) else (
        py -3.12 -c "import sys" >nul 2>nul
        if not errorlevel 1 set "PYTHON_EXE=py -3.12"
    )

    if "!PYTHON_EXE!"=="" (
        echo [ERROR] Python 3.12 kurulumundan sonra python.exe bulunamadi.
        echo [ERROR] Yeni CMD acip bu scripti tekrar calistirin.
        exit /b 1
    )
)

set "RECREATE_VENV=0"
if exist ".venv-win\Scripts\python.exe" (
    for /f "tokens=2 delims= " %%V in ('.venv-win\Scripts\python.exe --version 2^>^&1') do set "VENV_PY_VER=%%V"
    echo !VENV_PY_VER! | findstr /r "^3\.1[012]\." >nul
    if errorlevel 1 set "RECREATE_VENV=1"
)

if "%RECREATE_VENV%"=="1" (
    echo [INFO] Mevcut .venv-win uyumsuz Python surumuyle olusturulmus: !VENV_PY_VER!
    echo [INFO] .venv-win yeniden olusturuluyor...
    rmdir /s /q ".venv-win"
)

if not exist ".venv-win\Scripts\python.exe" (
    echo [INFO] Windows sanal ortami olusturuluyor...
    %PYTHON_EXE% -m venv .venv-win
    if errorlevel 1 exit /b 1
)

set "PY=.venv-win\Scripts\python.exe"

echo [INFO] pip guncelleniyor...
"%PY%" -m pip install --upgrade pip wheel "setuptools<82"
if errorlevel 1 exit /b 1

echo [INFO] Python bagimliliklari kuruluyor...
"%PY%" -m pip install numpy opencv-python imutils playsound==1.2.2 ultralytics
if errorlevel 1 exit /b 1

"%PY%" -c "import dlib" >nul 2>nul
if errorlevel 1 (
    echo [INFO] dlib kuruluyor...
    "%PY%" -m pip install dlib
    if errorlevel 1 (
        echo [INFO] dlib kurulumu basarisiz oldu, dlib-bin deneniyor...
        "%PY%" -m pip install dlib-bin
        if errorlevel 1 (
            echo [ERROR] dlib kurulamadi. Visual Studio Build Tools C++ veya uyumlu bir Python surumu gerekebilir.
            exit /b 1
        )
    )
)

if not exist "shape_predictor_68_face_landmarks.dat" (
    echo [ERROR] shape_predictor_68_face_landmarks.dat bu klasorde yok.
    echo [ERROR] Dosyayi proje klasorune koyup tekrar calistirin.
    exit /b 1
)

if not exist "haarcascade_frontalface_default.xml" (
    echo [ERROR] haarcascade_frontalface_default.xml bu klasorde yok.
    exit /b 1
)

if not exist "alarm.wav" (
    echo [WARNING] alarm.wav yok; uygulama sessiz calisacak.
    set "ALARM_ARG="
) else (
    set "ALARM_ARG=--alarm alarm.wav"
)

if not exist "yolov8n.pt" (
    echo [INFO] yolov8n.pt indiriliyor...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://github.com/ultralytics/assets/releases/download/v8.4.0/yolov8n.pt' -OutFile 'yolov8n.pt'"
    if errorlevel 1 exit /b 1
)

if "%RUN_SCAN%"=="1" (
    echo [INFO] Kamera indexleri taraniyor...
    "%PY%" scan_cameras.py
    exit /b %errorlevel%
)

echo [INFO] DroidCam kamera indexi: %CAMERA_INDEX%
echo [INFO] OpenCV backend: %CAMERA_BACKEND%
echo [INFO] Cikis icin uygulama penceresinde q tusuna basin.
"%PY%" app3.py -p shape_predictor_68_face_landmarks.dat %ALARM_ARG% -w "%CAMERA_INDEX%" --camera-backend "%CAMERA_BACKEND%"
