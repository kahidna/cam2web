FROM debian:13 AS builder

RUN apt update && apt update && apt install git build-essential libjpeg-dev -y

COPY . /app

RUN cd /app && bash -c "pushd . && cd src/tools/web2h/make/gcc/ && make && popd" \
    && bash -c "pushd . && cd src/apps/linux/ && make && popd"

FROM debian:13

RUN apt update && apt install libjpeg-dev -y && apt autoremove && apt autoclean

COPY --from=builder  /app/build/gcc/release/bin /usr/local/bin

EXPOSE 8000

CMD ["/usr/local/bin/cam2web"]
