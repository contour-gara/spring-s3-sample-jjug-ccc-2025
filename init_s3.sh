#!/bin/bash
# AWS Emulator はリソースをメモリに置くため、起動のたびにバケットを作り直す。
set -eu

# 起動中のエミュレータに対して docker compose up をやり直しても失敗しないよう、作成済みなら何もしない。
if aws s3api head-bucket --bucket jjug-ccc-2025 > /dev/null 2>&1; then
  exit 0
fi

aws s3 mb s3://jjug-ccc-2025
