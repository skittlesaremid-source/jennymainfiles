@echo off
echo checking if python 3.12 is installed

where python >nul 2>nul
if %errorlevel% neq 0 (
    echo python not found, downloading
    powershell -Command "Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.12.0/python-3.12.0-amd64.exe' -OutFile 'python-3.12.0-amd64.exe'"
    echo Installing Python 3.12...
    python-3.12.0-amd64.exe /quiet InstallAllUsers=1 PrependPath=1
    del python-3.12.0-amd64.exe
    echo python has been successfully installed
) else (
    echo python is already on your system.
)

echo Installing necessary Python packages...
python -m pip install --upgrade pip
python -m pip install pywin32 pycryptodome

echo all installations are complete