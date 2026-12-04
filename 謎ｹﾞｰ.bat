@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
color 0a

set /a p_hp=20
set /a p_max=20
set /a e_hp=15
set /a e_max=15
set "msg=スライムが あらわれた！"
set "e_face=( o . o )"

:battle
:: 敵のHPバー生成 (10段階)
set /a e_bar_len=(e_hp*10)/e_max
if !e_hp! gtr 0 if !e_bar_len! equ 0 set /a e_bar_len=1
set "e_bar="
for /L %%b in (1,1,10) do (
  if %%b leq !e_bar_len! (set "e_bar=!e_bar!█") else (set "e_bar=!e_bar!░")
)

:: 画面描画
cls
echo ==========================================
echo   スライム   HP: [!e_bar!] (!e_hp!/!e_max!)
echo ==========================================
echo.
echo                  .-------.
echo                 / !e_face! \
echo                '-----------'
echo.
echo ------------------------------------------
echo   勇者 (あなた)   HP: !p_hp! / !p_max!
echo ------------------------------------------
echo   !msg!
echo ==========================================

if !e_hp! leq 0 goto win
if !p_hp! leq 0 goto lose

echo  [1] たたかう   [2] かいふく   [3] にげる
choice /c 123 /n >nul

if errorlevel 3 goto run
if errorlevel 2 goto heal
if errorlevel 1 goto attack

:attack
set /a dmg=(%RANDOM% %% 4) + 3
set /a e_hp-=dmg
if !e_hp! lss 0 set /a e_hp=0
set "e_face=( ＞ ＜ )"
:: ヒット演出（一瞬白く光る）
color f0
ping 127.0.0.1 -n 1 -w 100 >nul
color 0a
set "msg=勇者の こうげき！ スライムに !dmg! のダメージ！"
if !e_hp! leq 0 (
  set "e_face=( x _ x )"
  goto battle
)
goto enemy_turn

:heal
set /a rec=(%RANDOM% %% 5) + 4
set /a p_hp+=rec
if !p_hp! gtr !p_max! set /a p_hp=!p_max!
set "e_face=( o . o )"
set "msg=かいふくの じゅもん！ HPが !rec! かいふくした！"
goto enemy_turn

:enemy_turn
set /a edmg=(%RANDOM% %% 4) + 2
set /a p_hp-=edmg
if !p_hp! lss 0 set /a p_hp=0
:: 被弾演出（一瞬赤く光る）
color 4f
ping 127.0.0.1 -n 1 -w 150 >nul
color 0a
set "e_face=( ^o^ )"
set "msg=!msg! ／ スライムの こうげき！ !edmg! のダメージ！"
goto battle

:win
echo.
echo  ★ スライムを たおした！ 勇者の しょうり！
pause
exit /b

:lose
echo.
echo  💀 勇者は ちからつきた... GAME OVER
pause
exit /b

:run
echo.
echo  💨 勇者は 全力で にげだした！
pause
exit /b

