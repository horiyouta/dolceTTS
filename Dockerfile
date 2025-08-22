# Hugging face spaces (CPU) でエディタ (server_editor.py) のデプロイ用

# See https://huggingface.co/docs/hub/spaces-sdks-docker-first-demo

FROM python:3.10

# ユーザー作成と権限設定
RUN useradd -m -u 1000 user
USER user
ENV HOME=/home/user \
    PATH=/home/user/.local/bin:$PATH

# 作業ディレクトリに移動し、ファイルをコピー
WORKDIR $HOME/app
RUN pip install --no-cache-dir --upgrade pip
COPY --chown=user . $HOME/app

# 必要なPythonライブラリをインストール
RUN pip install --no-cache-dir -r $HOME/app/requirements.txt

# --- ここからモデルのダウンロードと変換のステップを追加 ---

# モデルを保存するディレクトリを作成
# `bert\deberta-v2-large-japanese-char-wwm` のパスを再現
RUN mkdir -p bert/deberta-v2-large-japanese-char-wwm/

# モデル変換スクリプトを実行してモデルを配置
# `convert_model.py`は、このDockerfileと同じディレクトリに配置してください
RUN python convert_model.py

# --- ここまで追加 ---

# 必要に応じて制限を変更してください
CMD ["python", "server_editor.py", "--line_length", "50", "--line_count", "3", "--skip_static_files", "--skip_default_models", "--port", "7860"]
