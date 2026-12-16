rusty_teams_VERSION=$1
BUILD_VERSION=$2
ARCH=${3:-amd64}  # Default to amd64 if no architecture specified

if [ -z "$rusty_teams_VERSION" ] || [ -z "$BUILD_VERSION" ]; then
    echo "Usage: $0 <rusty_teams_version> <build_version> [architecture]"
    echo "Example: $0 0.10.1 1 amd64"
    echo "Example: $0 0.10.1 1 all    # Build for all architectures"
    echo "Supported architectures: amd64, all"
    exit 1
fi

# Function to map Debian architecture to the upstream .deb asset name
get_rusty_teams_release() {
    local arch=$1
    case "$arch" in
        "amd64")
            echo "rusty-teams-${rusty_teams_VERSION}-linux-x86_64"
            ;;
        *)
            echo ""
            ;;
    esac
}

# Function to build for a specific architecture
build_architecture() {
    local build_arch=$1
    local rusty_teams_release

    rusty_teams_release=$(get_rusty_teams_release "$build_arch")
    if [ -z "$rusty_teams_release" ]; then
        echo "❌ Unsupported architecture: $build_arch"
        echo "Supported architectures: amd64"
        return 1
    fi

    echo "Building for architecture: $build_arch using $rusty_teams_release"

    # Clean up any previous builds for this architecture
    rm -rf "$rusty_teams_release" || true
    rm -f "${rusty_teams_release}.deb" || true

    # Download upstream's .deb for this architecture
    if ! wget "https://github.com/danieldaeschle/rusty-teams/releases/download/v${rusty_teams_VERSION}/${rusty_teams_release}.deb"; then
        echo "❌ Failed to download Rusty Teams .deb for $build_arch"
        return 1
    fi

    # Unpack only the payload; the control data (and its Depends) is replaced by ours
    if ! dpkg-deb -x "${rusty_teams_release}.deb" "$rusty_teams_release"; then
        echo "❌ Failed to extract Rusty Teams .deb for $build_arch"
        return 1
    fi

    rm -f "${rusty_teams_release}.deb"

    if [ ! -f "$rusty_teams_release/usr/bin/teams" ] || [ ! -f "$rusty_teams_release/usr/share/applications/rusty-teams.desktop" ]; then
        echo "❌ Unexpected package layout: $rusty_teams_release/usr/bin/teams or rusty-teams.desktop not found"
        return 1
    fi

    # One package for every suite: upstream ships one binary per architecture,
    # so only the old ~<suite> version suffix ever differed. The fixed ~griffo
    # keeps it below the distro's own build of the same version.
    FULL_VERSION="$rusty_teams_VERSION-${BUILD_VERSION}~griffo_${build_arch}"
    echo "  Building $FULL_VERSION"

    if ! docker build . -t "rusty-teams-$build_arch" \
        --build-arg rusty_teams_VERSION="$rusty_teams_VERSION" \
        --build-arg BUILD_VERSION="$BUILD_VERSION" \
        --build-arg FULL_VERSION="$FULL_VERSION" \
        --build-arg ARCH="$build_arch" \
        --build-arg RUSTY_TEAMS_RELEASE="$rusty_teams_release"; then
        echo "❌ Failed to build Docker image for $build_arch"
        return 1
    fi

    id="$(docker create "rusty-teams-$build_arch")"
    if ! docker cp "$id:/rusty-teams_$FULL_VERSION.deb" - > "./rusty-teams_$FULL_VERSION.deb"; then
        echo "❌ Failed to extract .deb package for $build_arch"
        return 1
    fi

    if ! tar -xf "./rusty-teams_$FULL_VERSION.deb"; then
        echo "❌ Failed to extract .deb contents for $build_arch"
        return 1
    fi

    # Clean up extracted directory
    rm -rf "$rusty_teams_release" || true

    echo "✅ Successfully built for $build_arch"
    return 0
}

# Main build logic
if [ "$ARCH" = "all" ]; then
    echo "🚀 Building rusty-teams $rusty_teams_VERSION-$BUILD_VERSION for all supported architectures..."
    echo ""

    # All supported architectures (upstream publishes Linux builds for amd64 only)
    ARCHITECTURES=("amd64")

    for build_arch in "${ARCHITECTURES[@]}"; do
        echo "==========================================="
        echo "Building for architecture: $build_arch"
        echo "==========================================="

        if ! build_architecture "$build_arch"; then
            echo "❌ Failed to build for $build_arch"
            exit 1
        fi

        echo ""
    done

    echo "🎉 All architectures built successfully!"
    echo "Generated packages:"
    ls -la rusty-teams_*.deb
else
    # Build for single architecture
    if ! build_architecture "$ARCH"; then
        exit 1
    fi
fi
