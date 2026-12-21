"""Refresh managed Homebrew formulae from stable GitHub releases."""

import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

FORMULAE = ("jb", "stop", "sy", "tk")
VERSION = r"\d+\.\d+\.\d+"
PAIR = re.compile(r'^( +)url "([^"]+)"\n\1sha256 "([a-f0-9]{64})"$', re.MULTILINE)


def download_hash(url):
    data = subprocess.check_output(
        ["curl", "-fsSL", "--retry", "2", "--max-time", "90", url]
    )
    if not data:
        raise ValueError(f"empty download: {url}")
    return hashlib.sha256(data).hexdigest()


def render(name, text, release, verify=False):
    tag = release["tag_name"]
    if (
        not re.fullmatch("v" + VERSION, tag)
        or release["draft"]
        or release["prerelease"]
    ):
        raise ValueError(f"not a stable release: {tag}")
    (current,) = re.findall(rf'^  version "({VERSION})"$', text, re.MULTILINE)
    version = tag[1:]
    if version == current and not verify:
        return text
    if tuple(map(int, version.split("."))) < tuple(map(int, current.split("."))):
        raise ValueError(f"refusing downgrade from {current} to {version}")

    assets = {a["browser_download_url"]: a["digest"] for a in release["assets"]}
    source = f"https://github.com/nijaru/{name}/archive/refs/tags/{tag}.tar.gz"

    def refresh(match):
        _, template, old_hash = match.groups()
        if "#{version}" not in template:
            raise ValueError(f"URL must interpolate version: {template}")
        url = template.replace("#{version}", version)
        if url != source and not assets.get(url):
            raise ValueError(f"missing release asset or digest: {url}")
        digest = download_hash(url)
        if url != source and assets[url] != f"sha256:{digest}":
            raise ValueError(f"digest mismatch: {url}")
        return match[0].replace(old_hash, digest)

    result, count = PAIR.subn(refresh, text)
    if (
        not count
        or count != len(re.findall(r"^\s*url\b", text, re.MULTILINE))
        or count != text.count("sha256 ")
    ):
        raise ValueError("expected one SHA-256 per URL")
    return result.replace(f'version "{current}"', f'version "{version}"')


def main():
    verify = sys.argv[1:] == ["--verify"]
    failed = False
    for name in FORMULAE:
        try:
            path = Path(f"Formula/{name}.rb")
            text = path.read_text()
            release = json.loads(
                subprocess.check_output(
                    ["gh", "api", f"repos/nijaru/{name}/releases/latest"]
                )
            )
            updated = render(name, text, release, verify)
            if updated != text:
                if verify:
                    raise ValueError("formula differs from latest release")
                subprocess.run(["ruby", "-c"], input=updated, text=True, check=True)
                path.write_text(updated)
            print(
                name, release["tag_name"], "current" if updated == text else "updated"
            )
        except (ValueError, KeyError, subprocess.CalledProcessError) as error:
            print(f"{name}: {error}", file=sys.stderr)
            failed = True
    sys.exit(int(failed))


if __name__ == "__main__":
    main()
