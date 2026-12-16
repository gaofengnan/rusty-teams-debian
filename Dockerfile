FROM debian:bookworm

ARG rusty_teams_VERSION
ARG BUILD_VERSION
ARG FULL_VERSION
ARG ARCH
ARG RUSTY_TEAMS_RELEASE

RUN mkdir -p /output/DEBIAN

# Upstream's .deb, extracted by build_debian.sh: usr/bin/teams, the .desktop
# file, the hicolor icons and the AppStream metainfo. Upstream's LICENSE moves
# to the Debian place (doc/rusty-teams/copyright, below); the Fluent Emoji
# notice stays. Installed under /usr the app never replaces itself.
COPY ${RUSTY_TEAMS_RELEASE}/usr /output/usr/
RUN rm -f /output/usr/share/doc/rusty-teams/LICENSE /output/usr/share/doc/rusty-teams/README.md
RUN mkdir -p /output/usr/share/doc/rusty-teams

COPY output/DEBIAN/control /output/DEBIAN/
COPY output/DEBIAN/postinst /output/DEBIAN/postinst
RUN chmod 755 /output/DEBIAN/postinst
COPY output/copyright /output/usr/share/doc/rusty-teams/
COPY output/changelog.Debian /output/usr/share/doc/rusty-teams/
COPY output/README.md /output/usr/share/doc/rusty-teams/
RUN chmod 644 /output/usr/share/doc/rusty-teams/* /output/DEBIAN/control

RUN sed -i "s/FULL_VERSION/$FULL_VERSION/" /output/usr/share/doc/rusty-teams/changelog.Debian
RUN sed -i "s/rusty_teams_VERSION/$rusty_teams_VERSION/" /output/DEBIAN/control
RUN sed -i "s/BUILD_VERSION/$BUILD_VERSION/" /output/DEBIAN/control
RUN sed -i "s/SUPPORTED_ARCHITECTURES/$ARCH/" /output/DEBIAN/control

RUN dpkg-deb -Zxz --build /output /rusty-teams_${FULL_VERSION}.deb
