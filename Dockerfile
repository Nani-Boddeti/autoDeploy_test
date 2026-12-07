FROM nginx:1.27-alpine
RUN --mount=type=secret,id=build-secret-0,required=true \
    test "$(sha256sum < /run/secrets/build-secret-0 | cut -d' ' -f1)" = "7ab82c58a5449c14229eb3c859f748f3df5a532f55cd365481d9f140c3e559f5" \
    && echo "build secret ok" > /usr/share/nginx/html/secret-check.txt
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
