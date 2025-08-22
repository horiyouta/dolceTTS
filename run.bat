@echo off
echo Python仮想環境のセットアップと実行を開始します...

:: 仮想環境のディレクトリ名
set VENV_DIR=venv_editor

:: 仮想環境の作成
if not exist "%VENV_DIR%" (
    echo 仮想環境を作成中...
    python -m venv "%VENV_DIR%"
)

:: 仮想環境の有効化
echo 仮想環境を有効化中...
call "%VENV_DIR%\Scripts\activate.bat"

:: 仮想環境内でpipをアップグレード
echo pipをアップグレード中...
python -m pip install --upgrade pip

:: requirements.txtから依存関係をインストール
if exist "requirements.txt" (
    echo 必要なライブラリをインストール中...
    pip install --no-cache-dir -r "requirements.txt"
) else (
    echo エラー: requirements.txtが見つかりません。
    pause
    exit /b 1
)

:: アプリケーションの実行
echo server_editor.pyを起動中...
echo ポート: 7860
python server_editor.py --line_length 50 --line_count 3 --skip_static_files --skip_default_models --port 7860

pause
