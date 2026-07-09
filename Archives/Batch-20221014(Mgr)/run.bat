@echo off & pushd %~dp0 & title 深空之眼批处理工具 & color 0a

:_menu

cls

echo =========================说明=========================

echo.

echo #使用前需要对游戏更新文件提取，Android/data/com.yongshi.tenojo.ys

echo.

echo #然后用 AssetStudioGUI 对数据解包导出，将导出的 TextAsset 文件夹

echo.

echo #复制到当前目录下，然后按顺序执行 1 到 5 选项即可完成处理

echo.

echo #需要安装Python 3.x ，缺 chardet 的话执行选项 6

echo.

echo #read.txt(需要对哪些文件进行提取)

echo.

echo #处理完成的文件在output文件夹下

echo.

echo ======================================================

echo.

echo =====菜单=====

echo.

echo 1.清空目录

echo.

echo 2.查找转移

echo.

echo 3.文件改名

echo.

echo 4.解密文件

echo.

echo 5.格式转换

echo.

echo 6.安装chardet

echo.

echo A.一键执行

echo.

echo Q.退出工具

echo.

echo ==============

echo.

echo.

set /p input_result=选择执行项:

if %input_result% equ 1 goto _delfile

if %input_result% equ 2 goto _movefile

if %input_result% equ 3 goto _rename

if %input_result% equ 4 goto _unpack

if %input_result% equ 5 goto _conversion

if %input_result% equ 6 goto _install

if /i %input_result% equ A goto _allrun

if /i %input_result% equ Q goto _exited

pause

goto _menu

:_delfile

echo ===执行清空目录===

set working_dir=%~dp0

for /r %working_dir%input %%i in (*) do del %%i

for /r %working_dir%output %%i in (*) do del %%i

echo ===清空目录完成===

if "%~1" equ "run" (

call :_movefile "run"

) else (

pause & goto _menu

)

:_rename

echo ===执行文件改名===

py -3 ./lib/py-script/rename.py

echo ===文件改名完成===

if "%~1" equ "run" (

call :_unpack "run"

) else (

pause & goto _menu

)

:_unpack

echo ===正在执行解包===

setlocal enabledelayedexpansion

set count=0

set maxcount=0

set working_dir=%~dp0

dir /b .\input\ >files.txt

for /f %%i in (files.txt) do set /a maxcount+=1

for /f %%i in (files.txt) do (

py -3 !working_dir!lib\ljd-master\main.py !working_dir!\input\%%i >!working_dir!\output\%%i

set /a count+=1

call :_unpackTips !count! !maxcount!

)

echo ===执行解包完成===

endlocal

if "%~1" equ "run" (

call :_conversion "run"

) else (

pause & goto _menu

)

:_conversion

echo ===执行格式转换===

set working_dir=%~dp0

py -3 %working_dir%lib\py-script\conversion.py %working_dir%\output

echo ===格式转换完成===

if "%~1" equ "run" (

echo ===执行一键解包成功===

pause & goto _menu

) else (

pause & goto _menu

)

:_movefile

echo ===执行文件转移===

set working_dir=%~dp0

if exist "%working_dir%TextAsset" (

for /f %%e in ('dir /a-d /b *read*.txt') do (

for /f %%i in (%%e) do (

if exist "%working_dir%TextAsset\%%i" (

copy %working_dir%\TextAsset\%%i %working_dir%input\%%i

) else (

echo Finding file errors

)

)

)

) else (

echo 'directory does not exist'

)

echo ===文件转移完成===

if "%~1" equ "run" (

call :_rename "run"

) else (

pause & goto _menu

)

:_install

pip3 install chardet

pause & goto _menu

:_allrun
call :_delfile "run"

pause & goto _menu

:_exited
exit

:_unpackTips

echo Dispose... %~1 / %~2