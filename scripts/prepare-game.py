#!/usr/bin/env python3
"""Extract, decompile, patch, and package the Sardoinky LÖVE payload."""

from __future__ import annotations

import argparse
import hashlib
from pathlib import Path
import re
import shutil
import subprocess
import zipfile

ROOT = Path(__file__).resolve().parents[1]
EXE_MEMBER = "Sardoinky/Sardoinky/sardoinky.exe"
EXPECTED_LOVE_SHA256 = "b4e02f9fac88c0d467f13bc102f2fc01234c541d303129cec1a642141116a19c"
EXPECTED_LUA_COUNT = 185


def fused_payload(exe: bytes) -> bytes:
    """Return the appended ZIP payload without relying on 7-Zip."""
    eocd = exe.rfind(b"PK\x05\x06")
    if eocd < 0:
        raise RuntimeError("No ZIP end-of-central-directory record in fused executable")
    cd_size = int.from_bytes(exe[eocd + 12 : eocd + 16], "little")
    cd_offset = int.from_bytes(exe[eocd + 16 : eocd + 20], "little")
    comment_size = int.from_bytes(exe[eocd + 20 : eocd + 22], "little")
    start = eocd - comment_size - cd_size - cd_offset
    if start < 0:
        raise RuntimeError("Invalid fused ZIP offset")
    return exe[start:]


def extract_original() -> Path:
    original = ROOT / "sardoinky.original.love"
    archive = ROOT / "sardoinky.love"
    if not original.exists():
        if archive.exists():
            original.write_bytes(archive.read_bytes())
        else:
            source_zip = ROOT / "Sardoinky.zip"
            if not source_zip.exists():
                raise FileNotFoundError("Expected sardoinky.love or Sardoinky.zip")
            with zipfile.ZipFile(source_zip) as zf:
                original.write_bytes(fused_payload(zf.read(EXE_MEMBER)))
    digest = hashlib.sha256(original.read_bytes()).hexdigest()
    # Keep the checksum diagnostic rather than making a replacement payload unusable.
    print(f"Original payload: {original.stat().st_size} bytes, sha256={digest}")
    if digest != EXPECTED_LOVE_SHA256:
        print("WARNING: payload checksum differs from the inspected archive")
    return original


def decompile(original: Path, decompiler: Path) -> None:
    raw = ROOT / "build" / "raw"
    out = ROOT / "build" / "decompiled"
    shutil.rmtree(raw, ignore_errors=True)
    shutil.rmtree(out, ignore_errors=True)
    raw.mkdir(parents=True)
    out.mkdir(parents=True)
    with zipfile.ZipFile(original) as zf:
        for info in zf.infolist():
            name = info.filename.replace("\\", "/").lstrip("/")
            if not name or name.endswith("/") or not name.lower().endswith(".lua"):
                continue
            target = raw / name
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(zf.read(info))
    subprocess.run(
        [
            str(decompiler),
            str(raw),
            "--output",
            str(out),
            "--extension",
            ".lua",
            "--silent_assertions",
            "--force_overwrite",
        ],
        check=True,
    )
    decompiled = list(out.rglob("*.lua"))
    if len(decompiled) != EXPECTED_LUA_COUNT:
        raise RuntimeError(f"Expected {EXPECTED_LUA_COUNT} decompiled Lua files, found {len(decompiled)}")


def make_src(original: Path) -> list[str]:
    src = ROOT / "src"
    decompiled = ROOT / "build" / "decompiled"
    shutil.rmtree(src, ignore_errors=True)
    src.mkdir()
    with zipfile.ZipFile(original) as zf:
        for info in zf.infolist():
            name = info.filename.replace("\\", "/").lstrip("/")
            if not name or name.endswith("/") or name.lower().endswith(".lua"):
                continue
            target = src / name
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(zf.read(info))
    for source in decompiled.rglob("*.lua"):
        target = src / source.relative_to(decompiled)
        target.parent.mkdir(parents=True, exist_ok=True)
        data = source.read_bytes().replace(b"\r\n", b"\n")
        if data.startswith(b"\xef\xbb\xbf"):
            data = data[3:]
        target.write_bytes(data)
    return sorted(str(p.relative_to(src)) for p in src.rglob("*.lua"))


WEB_STUB = r'''-- Sardoinky web compatibility layer. Loaded before main.lua.
local function makeSteamStub()
    local stub = {}
    local function index(_, key)
        if key == "init" or key == "isSubscribed" then
            return function() return true end
        end
        if key == "restartAppIfNecessary" then
            return function() return false end
        end
        if key == "getPersonaName" then
            return function() return "Web Player" end
        end
        local value = makeSteamStub()
        rawset(stub, key, value)
        return value
    end
    return setmetatable({}, {
        __index = index,
        __call = function() return true end,
        __tostring = function() return "Steam web stub" end,
    })
end

package.preload["luasteam"] = function()
    return makeSteamStub()
end

package.preload["ffi"] = function()
    return makeSteamStub()
end

Steam = makeSteamStub()

local platform = {}
platform.isWeb = true
platform.isDev = false
platform.isSteamDeck = false
platform.isFused = false
platform.os = "Web"
package.preload["platform"] = function()
    return platform
end

if love and love.window and love.window.showMessageBox then
    love.window.showMessageBox = function()
        return 1
    end
end

-- Phones get a smaller backing store: the full-screen passes cost the most there, and the
-- page scales the canvas up to the viewport anyway.
do
    local function pickSize()
        local target

        if type(arg) == "table" then
            for index = 1, #arg do
                if arg[index] == "--res" and type(arg[index + 1]) == "string" then
                    target = arg[index + 1]
                end
            end
        end

        local width, height = (target or ""):match("^(%d+)x(%d+)$")
        width, height = tonumber(width), tonumber(height)

        if not width or not height then
            local ok, screenWidth, screenHeight = pcall(love.window.getDesktopDimensions)

            if not ok or not screenWidth or not screenHeight or screenWidth <= 0 or screenHeight <= 0 then
                return nil
            end

            width = math.max(640, math.min(1280, math.floor(math.min(screenWidth, screenHeight) * 1.5 + 0.5)))
            height = math.floor(width * 9 / 16 + 0.5)
        end

        if width < 320 or height < 180 then
            return nil
        end

        return width, height
    end

    local width, height = pickSize()

    if width and height and love and love.timer and love.timer.step then
        local applied = false
        local step = love.timer.step

        love.timer.step = function(...)
            if not applied then
                applied = true

                local currentWidth, currentHeight = love.graphics.getDimensions()

                if currentWidth ~= width or currentHeight ~= height then
                    local ok, message = pcall(love.window.setMode, width, height, {
                        fullscreen = false,
                        resizable = false,
                        vsync = 1,
                        highdpi = false,
                        usedpiscale = false
                    })
                    print("[web] render size " .. width .. "x" .. height .. (ok and "" or (" (setMode failed: " .. tostring(message) .. ")")))
                end
            end

            return step(...)
        end
    else
        print("[web] render size unchanged at " .. love.graphics.getWidth() .. "x" .. love.graphics.getHeight())
    end
end

-- The web shell keeps its loading bar up until the game has actually presented a frame.
do
    local present = love.graphics.present
    local announced = false
    love.graphics.present = function(...)
        local result = present(...)
        if not announced then
            announced = true
            print("[web] first frame presented")
        end
        return result
    end
end

-- Saves live in the in-memory filesystem until the page pushes them to IndexedDB, and
-- love.js only does that from a beforeunload handler that mobile browsers drop. Tell the
-- page whenever a file is written so it can flush the save right away.
do
    for _, name in ipairs({"write", "remove"}) do
        local original = love.filesystem[name]

        if original then
            love.filesystem[name] = function(...)
                local results = {original(...)}

                print("[web] files changed")

                return unpack(results)
            end
        end
    end

    if love.filesystem.getSaveDirectory then
        print("[web] save directory: " .. tostring(love.filesystem.getSaveDirectory()))
    end
end

if love and love.graphics then
    local ok, renderer, version, vendor = pcall(love.graphics.getRendererInfo)
    if ok then
        print("[web] renderer: " .. tostring(renderer) .. " / " .. tostring(version) .. " / " .. tostring(vendor))
    end
    for _, name in ipairs({"newImage", "newCanvas", "newShader", "newFont"}) do
        local original = love.graphics[name]
        if original then
            love.graphics[name] = function(...)
                local n = select("#", ...)
                local args = {...}
                local result = {pcall(original, unpack(args, 1, n))}
                if not result[1] then
                    local parts = {}
                    for index = 1, n do
                        local value = args[index]
                        parts[#parts + 1] = type(value) == "string" and ('"' .. value .. '"') or type(value)
                    end
                    print("[web] " .. name .. " failed: " .. tostring(result[2]))
                    print("[web] args(" .. n .. "): " .. table.concat(parts, ", "))
                    print(debug.traceback("", 2))
                    error(result[2], 0)
                end
                return unpack(result, 2, #result)
            end
        end
    end
end
'''


# The backdrop swirl runs full-screen every frame. The shipped shader sums five
# four-octave noise fields (80 corner hashes per pixel); two octaves keep the same
# banded look and amplitude at half the per-pixel cost.
SWIRL_SHADER = r'''extern number time;
extern vec2 screen_size;
extern vec4 pale_band;
extern vec4 dark_band;
extern number band_count;
extern number warp;
extern number drift;
extern number churn;
extern number edge_glow;
extern number chunk;
extern vec2 parallax_offset;

float cellHash(vec2 cell) {
    cell = mod(cell, 64.0);
    float foldA = fract(cell.x * 0.1213 + cell.y * 0.4719 + 0.137);
    float foldB = fract(cell.y * 0.1937 + cell.x * 0.3271 + 0.611);
    float mixed = fract(foldA * (foldB * 53.9 + 17.3));
    return fract(mixed * (foldA + 3.71) * 29.3 + foldB);
}

vec2 cornerSlope(vec2 cell) {
    float slopeHash = cellHash(cell);
    return vec2(slopeHash, fract(slopeHash * 13.37 + 0.29)) * 2.0 - 1.0;
}

float gradientNoise(vec2 point) {
    vec2 cell    = floor(point);
    vec2 cellPos = fract(point);
    vec2 fade    = cellPos * cellPos * cellPos * (cellPos * (cellPos * 6.0 - 15.0) + 10.0);
    float corner00 = dot(cornerSlope(cell),                  cellPos);
    float corner10 = dot(cornerSlope(cell + vec2(1.0, 0.0)), cellPos - vec2(1.0, 0.0));
    float corner01 = dot(cornerSlope(cell + vec2(0.0, 1.0)), cellPos - vec2(0.0, 1.0));
    float corner11 = dot(cornerSlope(cell + vec2(1.0, 1.0)), cellPos - vec2(1.0, 1.0));
    return mix(mix(corner00, corner10, fade.x), mix(corner01, corner11, fade.x), fade.y);
}

float layered(vec2 point) {
    float total = 0.5 * gradientNoise(point);
    point = vec2(point.x * 0.8 - point.y * 0.6,
                 point.x * 0.6 + point.y * 0.8) * 2.03 + vec2(17.3, -9.1);
    return total + 0.25 * gradientNoise(point);
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    float pixelSize = length(screen_size) / chunk;
    vec2 snappedUv  = floor(screenPos / pixelSize) * pixelSize / screen_size;

    float screenAspect = screen_size.x / screen_size.y;
    vec2 fieldPos = (snappedUv - 0.5) * vec2(screenAspect, 1.0) * 3.0;
    fieldPos += parallax_offset * 0.45;

    float clock = time;
    float bend  = warp * 3.4;

    vec2 coarseFlow = vec2(
        layered(fieldPos + vec2(clock * drift * 0.08, -clock * drift * 0.05)),
        layered(fieldPos.yx + vec2(13.1 - clock * drift * 0.06, -4.7 + clock * drift * 0.07))
    );
    vec2 curledPos = fieldPos + bend * vec2(-coarseFlow.y, coarseFlow.x);

    vec2 fineFlow = vec2(
        layered(curledPos * 1.15 + vec2(-7.4 + clock * churn * 0.025, 3.3)),
        layered(curledPos * 1.15 + vec2(4.6, 11.8 - clock * churn * 0.03))
    );

    float raw = clamp(layered(fieldPos + bend * (fineFlow + 0.5 * coarseFlow)) * 0.5 + 0.5, 0.0, 1.0);
    float posterized = raw;

    float levels = max(floor(band_count + 1.0), 2.0);
    posterized = floor(posterized * levels) / (levels - 1.0);

    float bandEdge = fract(raw * levels);
    float outline = (1.0 - smoothstep(0.0, 0.22, bandEdge))
                  + (1.0 - smoothstep(0.78, 1.0, 1.0 - bandEdge));
    outline = clamp(outline, 0.0, 1.0);

    vec4 result = mix(dark_band, pale_band, step(0.5, posterized));

    result.rgb *= 1.0 - outline * 0.85;
    result.rgb += pale_band.rgb * outline * edge_glow * 0.4;

    result.a = color.a;
    return result;
}
'''


def write_lf(path: Path, text: str) -> None:
    with path.open("w", encoding="utf-8", newline="\n") as handle:
        handle.write(text)


def patch_sources(lua_files: list[str]) -> list[str]:
    src = ROOT / "src"
    changed: list[str] = []
    for rel in lua_files:
        path = src / rel
        text = path.read_text(encoding="utf-8-sig")
        original = text
        text = re.sub(r'(\bnewSource\s*\([^)]*?)(["\'])stream\2', r'\1"static"', text)
        # WebGL 1 cannot generate mipmaps for non-power-of-two textures.
        text = re.sub(r'mipmaps\s*=\s*true', 'mipmaps = false', text)
        text = re.sub(r'(?m)^[^\n]*:setMipmapFilter\([^\n]*', '-- mipmap filtering disabled for WebGL 1', text)
        if rel == "prefs.lua":
            # The CRT composite is a second full-screen shader pass; keep it opt-in on web.
            text = re.sub(r'(?m)^(\s*)crt = true(,?)$', r'\1crt = false\2', text)
        if text != original:
            write_lf(path, text)
            changed.append(rel)
    write_lf(src / "web.lua", WEB_STUB)
    write_lf(src / "assets/shaders/swirl.glsl", SWIRL_SHADER)
    changed.append("assets/shaders/swirl.glsl")
    # web.lua registers a package.preload stub for "platform", so the original module
    # never loads in the browser build.
    platform_module = src / "platform.lua"
    if platform_module.exists():
        platform_module.unlink()
        changed.append("platform.lua")
    conf = '''function love.conf(t)
    t.identity = "sardoinky"
    t.title = "SARDOINKY"
    t.version = "11.4"
    t.console = false
    t.window.title = "SARDOINKY"
    t.window.icon = "assets/icon.png"
    t.window.width = 1280
    t.window.height = 720
    t.window.minwidth = 800
    t.window.minheight = 450
    t.window.resizable = false
    t.window.fullscreen = false
    t.window.highdpi = false
    t.window.usedpiscale = false
    t.window.vsync = 1
end
'''
    write_lf(src / "conf.lua", conf)
    main = (src / "main.lua").read_text(encoding="utf-8-sig")
    if 'require("web")' not in main:
        write_lf(src / "main.lua", 'require("web")\n\n' + main)
    changed.extend(["web.lua", "conf.lua", "main.lua"])
    return changed


def package_src() -> None:
    output = ROOT / "sardoinky.love"
    # Fixed timestamps keep the archive byte-identical between builds, so the browser's
    # cached copy of the game package stays valid after unrelated page deploys.
    with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=6) as zf:
        for path in sorted((ROOT / "src").rglob("*")):
            if not path.is_file():
                continue
            info = zipfile.ZipInfo(path.relative_to(ROOT / "src").as_posix(), date_time=(2020, 1, 1, 0, 0, 0))
            info.compress_type = zipfile.ZIP_DEFLATED
            info.external_attr = 0o644 << 16
            zf.writestr(info, path.read_bytes(), compresslevel=6)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--decompiler", type=Path, help="LuaJIT Decompiler v2 executable")
    parser.add_argument("--no-decompile", action="store_true", help="Reuse build/decompiled")
    parser.add_argument("--package-only", action="store_true")
    args = parser.parse_args()
    if args.package_only:
        package_src()
        return
    original = extract_original()
    if not args.no_decompile:
        if not args.decompiler:
            parser.error("--decompiler is required unless --no-decompile is used")
        decompile(original, args.decompiler.resolve())
    lua_files = make_src(original)
    changed = patch_sources(lua_files)
    package_src()
    print("Patched: " + ", ".join(sorted(set(changed))))


if __name__ == "__main__":
    main()
