@echo off
setlocal

REM ====== НАСТРОЙКИ ======
REM Твой ключ и URL из прошлого файла
set "ANTHROPIC_AUTH_TOKEN=sk-944977aed92e7f0d-62a67d-b538aa04"
set "ANTHROPIC_BASE_URL=http://localhost:20128/v1"

REM Дополнительные параметры
set "CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=1"
set "ANTHROPIC_MODEL=kr/claude-sonnet-4.5"

echo Starting OmniRoute...
REM Запускаем OmniRoute в новом окне, чтобы он не блокировал консоль
start "" cmd /c "omniroute"

echo Waiting for OmniRoute to initialize...
REM Пауза 5 секунд, чтобы сервер успел подняться
timeout /t 5 /nobreak >nul

echo Starting Claude Code...
REM Запускаем Claude в текущем окне
claude

endlocal

