@echo off
call npm install
start "Lantern Bay Relay" cmd /c npm run server
call npm run dev -- --open
