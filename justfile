set windows-shell := ["powershell", "-NoProfile", "-Command"]

gradlew := if os_family() == "windows" { "./gradlew.bat" } else { "./gradlew" }

default:
    @just --list

# Compile and package the mod jar into build/libs
build:
    {{gradlew}} build

# Launch a Minecraft client with the mod loaded
client:
    {{gradlew}} runClient

# Launch a dedicated server with the mod loaded (accept the EULA in run/eula.txt first)
server:
    {{gradlew}} runServer

# Decompile Minecraft sources for reading vanilla code in the IDE
sources:
    {{gradlew}} genSources

# Build and upload this version to Modrinth (needs MODRINTH_TOKEN)
publish changelog="":
    {{gradlew}} build modrinth "-Pchangelog={{changelog}}"

# Show what `publish` would upload, without uploading
publish-dry changelog="":
    {{gradlew}} build modrinth -PdryRun "-Pchangelog={{changelog}}"

# Run the release workflow on GitHub (Modrinth + GitHub release) for the pushed main branch
release changelog="":
    gh workflow run release.yml --ref main -f "changelog={{changelog}}"

clean:
    {{gradlew}} clean

# Show Fabric's recommended versions for the latest stable Minecraft
versions:
    npx -y @fabricmc/cli@latest versions
