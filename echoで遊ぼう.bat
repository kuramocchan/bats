@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
color 0a

set "spin=-\|/"
set /a n=0
set /a max=40

:wait
set /a rem=(max-n+3)/4
set /a pct=(n*100)/max

:: 1. スピナー
set /a s_idx=n %% 4
for %%i in (!s_idx!) do set "ch=!spin:~%%i,1!"

:: 2. ドットアニメーション
set /a d_idx=n %% 3
if !d_idx!==0 set "dots=.  "
if !d_idx!==1 set "dots=.. "
if !d_idx!==2 set "dots=..."

:: 3. プログレスバー (20段階)
set /a filled=(n*20)/max
set "bar="
for /L %%b in (1,1,20) do (
  if %%b leq !filled! (
    set "bar=!bar!█"
  ) else (
    set "bar=!bar!░"
  )
)

:: 4. 走るAAの歩幅（左側のスペース）とポーズ切り替え
set "pad="
for /L %%s in (1,1,!filled!) do set "pad=!pad! "

set /a pose=n %% 2
if !pose!==0 (
  set "aa1=!pad!  /\_/\"
  set "aa2=!pad! ( o.o )  ﾀｯﾀｯﾀ..."
  set "aa3=!pad!  > ^ < "
) else (
  set "aa1=!pad!  /\_/\"
  set "aa2=!pad! ( ^o^ )  ｽﾀﾀﾀﾀ..."
  set "aa3=!pad!  /   \ "
)

:: 5. タイトル更新＆画面描画（パラパラ漫画）
title [!ch!] AAアニメーション実行中 (!pct!%%) - 残り !rem! 秒

cls
echo ==================================================
echo   [!ch!] なんちゃら処理実行中!dots! (残り !rem! 秒)
echo ==================================================
echo.
echo !aa1!
echo !aa2!
echo !aa3!
echo --------------------------------------------------
echo  進捗: [!bar!] !pct!%%
echo ==================================================

set /a n+=1
if !n! gtr !max! goto done

ping 127.0.0.1 -n 1 -w 250 >nul
goto wait

:done
title 完了しました！
cls
echo ==================================================
echo   [✓] すべての処理が完了しました！
echo ==================================================
echo.
echo                       /\_/\   ＜ ｺﾞｰﾙﾆｬ!
echo                      ( *´ω` )
echo                       > ^ < 
echo --------------------------------------------------
echo  進捗: [████████████████████] 100%%
echo ==================================================
echo.
pause




