FROM rocker/verse:latest AS builder

WORKDIR /site

RUN wget -q https://quarto.org/download/latest/quarto-linux-amd64.deb -O quarto.deb && \
    dpkg -i quarto.deb && \
    rm quarto.deb

COPY . .
RUN quarto render --to html

FROM nginx:alpine
COPY --from=builder /site/_site /usr/share/nginx/html
EXPOSE 80
