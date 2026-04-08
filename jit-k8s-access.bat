@echo off
echo ===============================
echo Kubernetes JIT IAM
echo ===============================

set /p dev=Developer Name:
set /p time=Access Time (seconds):

echo Request from %dev%

set /p approve=Approve? (y/n):

if /i "%approve%" NEQ "y" (
 echo Denied
 pause
 exit
)

echo Creating ephemeral pod...
kubectl run jit-pod --image=ubuntu --restart=Never -- sleep %time%

echo Access granted to %dev%
echo Pod: jit-pod

timeout /t %time%

echo Revoking access...
kubectl delete pod jit-pod

echo Access expired
pause