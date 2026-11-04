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

clean:
    {{gradlew}} clean

# Show Fabric's recommended versions for the latest stable Minecraft
versions:
    npx -y @fabricmc/cli@latest versions
