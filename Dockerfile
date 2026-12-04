# Allows you to run this app easily as a docker container.
# See README.md for more details.
#
# 1. Build the image with: docker build -t test/vaadin-simple-security-example:latest .
# 2. Run the image with: docker run --rm -ti -p8080:8080 test/vaadin-simple-security-example
#
# Uses Docker Multi-stage builds: https://docs.docker.com/build/building/multi-stage/

# The "Build" stage. Copies the entire project into the container, into the /app/ folder, and builds it.
FROM eclipse-temurin:21 AS builder
COPY . /app/
WORKDIR /app/
RUN --mount=type=cache,target=/root/.gradle,sharing=locked --mount=type=cache,target=/root/.vaadin,sharing=locked ./gradlew clean build -Pvaadin.productionMode --no-daemon
WORKDIR /app/build/distributions/
RUN tar xvf vaadin-simple-security-example.tar
# At this point, we have the app (executable bash scrip plus a bunch of jars) in the
# /app/build/distributions/vaadin-simple-security-example/ folder.

# The "Run" stage. Start with a clean image, and copy over just the app itself, omitting gradle, npm and any intermediate build files.
FROM eclipse-temurin:21
COPY --from=builder /app/build/distributions/vaadin-simple-security-example /app/
WORKDIR /app/bin
EXPOSE 8080
ENTRYPOINT ["./vaadin-simple-security-example"]

