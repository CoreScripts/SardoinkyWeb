#!/usr/bin/env python3
"""Extract, decompile, patch, and package the Sardoinky LÖVE payload."""

from __future__ import annotations

import argparse
import hashlib
import json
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
        if text != original:
            write_lf(path, text)
            changed.append(rel)
    write_lf(src / "web.lua", WEB_STUB)
    conf = '''function love.conf(t)
    t.identity = "sardoinky"
    t.title = "SARDOINKY"
    t.version = "11.4"
    t.console = false
    t.window.title = "SARDOINKY"
    t.window.icon = "assets/icon.png"
    t.window.width = 1920
    t.window.height = 1080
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
    with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=6) as zf:
        for path in sorted((ROOT / "src").rglob("*")):
            if path.is_file():
                zf.write(path, path.relative_to(ROOT / "src").as_posix())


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
    manifest = {
        "original_sha256": hashlib.sha256(original.read_bytes()).hexdigest(),
        "packaged_sha256": hashlib.sha256((ROOT / "sardoinky.love").read_bytes()).hexdigest(),
        "lua_files": len(lua_files),
        "patched_files": sorted(set(changed)),
        "native_dependencies_omitted": [
            "love.dll", "lua51.dll", "luasteam.dll", "steam_api64.dll", "SDL2.dll",
            "OpenAL32.dll", "mpg123.dll", "msvcp120.dll", "msvcr120.dll",
        ],
    }
    (ROOT / "build").mkdir(exist_ok=True)
    (ROOT / "build" / "patch-manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(json.dumps(manifest, indent=2))


if __name__ == "__main__":
    main()
