@echo off

echo ===== 增强版代理收集工具启动器 =====
echo.
echo 正在检查Python环境...
python --version >nul 2>nul
if %errorlevel% neq 0 (
    echo 错误: 未找到Python环境，请先安装Python。
    echo 访问 https://www.python.org/downloads/ 下载并安装Python
    pause
    exit /b 1
)

echo 正在检查必要的依赖...
pip show requests >nul 2>nul
if %errorlevel% neq 0 (
    echo 正在安装requests库...
    pip install requests -i https://pypi.tuna.tsinghua.edu.cn/simple/
)

echo.
echo 准备启动增强版代理收集工具...
echo 工具将从Fofa API获取代理数据并进行筛选
echo 请耐心等待，这可能需要几分钟时间...
echo.

REM 获取当前脚本所在目录
set "script_dir=%~dp0"

REM 在脚本所在目录运行Python脚本
cd /d "%script_dir%"
python "enhanced_proxy_collector.py"

if %errorlevel% neq 0 (
    echo.
echo 工具运行出错，请检查错误信息。
) else (
    echo.
echo 工具运行完成！
echo 请查看以下文件获取结果：
echo - enhanced_fofa_results.txt - 爬取的原始代理数据
 echo - enhanced_open_ports.txt - 端口开放的代理列表
 echo - enhanced_valid_proxies.txt - 最终验证有效的代理列表
)

echo.
echo ===== 按任意键退出 =====
pause >nul