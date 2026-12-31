<<<<<<< 3bfaa9c0f4ef7536ee5841b9a8add1ad61b544fe
FROM python:3.15.3-alpine3.24@sha256:315e3e6a49546e67c43efebfa20a946677288ac700f2361a1726d04ed202a18c
=======
FROM python:3.15.3-alpine3.25@sha256:13776e2caf0d34b5e76aedb7cec8682d4912b694e2cfda15ec7391124c1d211b
>>>>>>> 451a4b28505939c1f3b9bc7e4c14d4566cff7706

RUN apk --no-cache add git curl bash jq

COPY scripts scripts

# install pyflakes
RUN ./scripts/install-pyflakes.sh

# install shellcheck
RUN ./scripts/install-shellcheck.sh

# install actionlint
RUN OSTYPE=linux-gnu ./scripts/install-actionlint.sh

# install reviewdog
RUN ./scripts/install-reviewdog.sh

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
