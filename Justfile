asm8080 := "bunx --bun --no-install asm8080"

default: verify test

install:
    bun install --frozen-lockfile

# build/dizzy.rkr, .lst, .sym
build: install
    mkdir -p build
    {{asm8080}} src/dizzy.asm -l --format rkr --trailer-padding 2 -o build

# byte-for-byte comparison with the published program
verify: build
    cmp build/dizzy.rkr original/dizzy75.rkr
    @echo "identical to original/dizzy75.rkr"

# behaviour, and the same with the code moved
test: install
    bun test

# the whole game as build/playthrough.mp4; needs ../rk86-js, ffmpeg and uv
video: install
    mkdir -p build
    bun tools/record.ts build/playthrough.mp4

# docs/images/map.png, all the rooms on one picture; needs ../rk86-js
map: install
    bun tools/map.ts docs/images/map.png

clean:
    rm -rf build node_modules
