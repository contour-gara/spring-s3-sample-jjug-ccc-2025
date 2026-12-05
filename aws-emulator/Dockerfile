# 手元と CI で同じベースイメージを使うため、2023-minimal ではなく日付入りのタグで固定する。
FROM public.ecr.aws/amazonlinux/amazonlinux:2023.12.20261204.0-minimal

# AWS Emulator は公式イメージを公開していないため、RPM を導入してイメージを作る。
# 手元と CI で同じバージョンを使うため、AWS_EMULATOR_VERSION でバージョンを固定する。
# uname -m でアーキテクチャごとの RPM を切り替える。
ARG AWS_EMULATOR_VERSION=1.0.1046
RUN curl -fsSL -o /tmp/aws-emulator.rpm "https://downloads.aws.com/aws-emulator/packages/aws-emulator/LTS/aws-emulator-${AWS_EMULATOR_VERSION}-1-$(uname -m).rpm" \
    && rpm -i /tmp/aws-emulator.rpm \
    && rm /tmp/aws-emulator.rpm

# コンテナの外から接続するため、-b 0.0.0.0 ですべてのアドレスで待ち受ける。
# アプリやテストの固定アクセスキーで接続するため、-a off で認証を無効化する。
# 使い捨てコンテナ起動ごとの新規インストール計上を防ぐため、-t off でテレメトリを切る。
EXPOSE 9297
ENTRYPOINT ["aws-emulator", "-b", "0.0.0.0", "-p", "9297", "-a", "off", "-t", "off"]
