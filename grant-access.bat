@echo off
echo =====================================
echo Dynamic JIT IAM System
echo =====================================
echo.

set /p dev=Enter Developer Name: 
set /p resource=Enter Resource (container/vm): 
set /p time=Enter access time (seconds): 

echo.
echo %dev% requesting %resource% access for %time% seconds
echo.

set /p approve=Manager approve? (y/n): 

if /i "%approve%" NEQ "y" (
    echo Access Denied!
    echo %date% %time% - %dev% - DENIED >> access-log.txt
    pause
    exit
)

echo Creating temporary container...
docker run -dit --name jit-container ubuntu

echo Access granted to %dev%
echo.

echo %date% %time% - %dev% - APPROVED - %resource% >> access-log.txt

timeout /t %time%

echo Revoking access...
docker rm -f jit-container

echo %date% %time% - %dev% - REVOKED >> access-log.txt

echo Access expired!
pause