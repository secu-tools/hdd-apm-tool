@echo off
REM Copyright (c) 2026 Jack L. (Cpt-JackL) (https://jack-l.com)
REM SPDX-License-Identifier: MIT
REM HDD APM Tool build script for Windows CMD.
REM Forwards all arguments to build.ps1 - see "Building"
REM in README.md for usage and flags.
REM
REM Targets:  -windows -linux -darwin -amd64 -arm64 -all -native
REM Actions:  -test -integration -teste2e -testsmoke -testscripts -testall
REM           -coverage -clean -deb -rpm
REM Project:  (none)
REM
REM Examples:
REM   build.cmd                  linux + windows, amd64
REM   build.cmd -all -deb -rpm   every target, linux packaged as deb and rpm
REM   build.cmd -test            unit tests + fuzz seed corpus
REM
REM Binaries: hdd-apm-tool_<VER>-<OS>-<ARCH>[.exe]

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1" %*
exit /b %ERRORLEVEL%
