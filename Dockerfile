# Ubuntuをベースにした最強の軽量サーバー環境を作る
FROM ubuntu:22.04

# 途中で止まらないように設定
ENV DEBIAN_FRONTEND=noninteractive

# 必要なツール（ブラウザ、画面転送ツール、デスクトップ環境）を全部ぶち込む
RUN apt-get update && apt-get install -y \
    wget \
    curl \
    unzip \
    xfce4 \
    xfce4-goodies \
    tigervnc-standalone-server \
    novnc \
    websockify \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# 作業用ディレクトリを作る
WORKDIR /app

# ユーザー権限の設定
RUN useradd -ms /bin/bash appuser
USER appuser
WORKDIR /home/appuser

# noVNC（ブラウザで画面を見るための仕組み）のポートや設定を準備
EXPOSE 7860

# サーバーが起動したときに、自動でデスクトップと画面転送をスタートさせる起動スクリプトを指定
CMD ["bash", "-c", "vncserver :1 -geometry 1280x720 -depth 24 && websockify --web=/usr/share/novnc/ 7860 localhost:5901"]
