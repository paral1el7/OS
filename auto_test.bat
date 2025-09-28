@echo off
cd /d %~dp0

REM 创建输出目录和子目录
if not exist output mkdir output
if not exist output\bzip mkdir output\bzip
if not exist output\gcc mkdir output\gcc
if not exist output\sixpack mkdir output\sixpack
if not exist output\swim mkdir output\swim

REM bzip
echo ========== bzip.trace 4 rand quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 4 rand quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 4 lru quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 4 lru quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 4 clock quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 4 clock quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 8 rand quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 8 rand quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 8 lru quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 8 lru quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 8 clock quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 8 clock quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 32 rand quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 32 rand quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 32 lru quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 32 lru quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 32 clock quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 32 clock quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 64 rand quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 64 rand quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 64 lru quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 64 lru quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 64 clock quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 64 clock quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 256 rand quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 256 rand quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 256 lru quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 256 lru quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 256 clock quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 256 clock quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 512 rand quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 512 rand quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 512 lru quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 512 lru quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

echo ========== bzip.trace 512 clock quiet ==========>> output\bzip\result.txt
python memsim.py bzip.trace 512 clock quiet >> output\bzip\result.txt
echo.>> output\bzip\result.txt

REM gcc
echo ========== gcc.trace 4 rand quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 4 rand quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 4 lru quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 4 lru quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 4 clock quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 4 clock quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 8 rand quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 8 rand quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 8 lru quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 8 lru quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 8 clock quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 8 clock quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 32 rand quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 32 rand quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 32 lru quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 32 lru quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 32 clock quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 32 clock quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 64 rand quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 64 rand quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 64 lru quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 64 lru quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 64 clock quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 64 clock quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 256 rand quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 256 rand quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 256 lru quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 256 lru quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 256 clock quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 256 clock quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 512 rand quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 512 rand quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 512 lru quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 512 lru quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

echo ========== gcc.trace 512 clock quiet ==========>> output\gcc\result.txt
python memsim.py gcc.trace 512 clock quiet >> output\gcc\result.txt
echo.>> output\gcc\result.txt

REM sixpack
echo ========== sixpack.trace 4 rand quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 4 rand quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 4 lru quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 4 lru quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 4 clock quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 4 clock quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 8 rand quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 8 rand quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 8 lru quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 8 lru quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 8 clock quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 8 clock quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 32 rand quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 32 rand quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 32 lru quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 32 lru quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 32 clock quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 32 clock quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 64 rand quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 64 rand quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 64 lru quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 64 lru quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 64 clock quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 64 clock quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 256 rand quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 256 rand quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 256 lru quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 256 lru quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 256 clock quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 256 clock quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 512 rand quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 512 rand quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 512 lru quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 512 lru quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

echo ========== sixpack.trace 512 clock quiet ==========>> output\sixpack\result.txt
python memsim.py sixpack.trace 512 clock quiet >> output\sixpack\result.txt
echo.>> output\sixpack\result.txt

REM swim
echo ========== swim.trace 4 rand quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 4 rand quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 4 lru quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 4 lru quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 4 clock quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 4 clock quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 8 rand quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 8 rand quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 8 lru quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 8 lru quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 8 clock quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 8 clock quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 32 rand quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 32 rand quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 32 lru quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 32 lru quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 32 clock quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 32 clock quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 64 rand quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 64 rand quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 64 lru quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 64 lru quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 64 clock quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 64 clock quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 256 rand quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 256 rand quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 256 lru quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 256 lru quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 256 clock quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 256 clock quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 512 rand quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 512 rand quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 512 lru quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 512 lru quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo ========== swim.trace 512 clock quiet ==========>> output\swim\result.txt
python memsim.py swim.trace 512 clock quiet >> output\swim\result.txt
echo.>> output\swim\result.txt

echo All experiments finished!
pause