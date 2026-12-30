#!/usr/bin/env python3
"""Zip the running Minecraft world and commit it with Git LFS to the branch 'world-snapshots'.

    python3 world_snapshot.py          # create world.zip and commit it locally
    python3 world_snapshot.py --push   # the same, then push to GitHub

The working tree and the current branch of the world repository are not touched.
"""
import argparse, os, shutil, subprocess, sys, tempfile, time, zipfile
from datetime import datetime
from pathlib import Path

SERVER_DIRECTORY = Path("/srv/minecraft")
WORLD_DIRECTORY = SERVER_DIRECTORY / "world"
CONSOLE_PIPE = Path("/run/minecraft.stdin")
LOG_FILE = SERVER_DIRECTORY / "logs" / "latest.log"
BRANCH = "world-snapshots"
# own LFS storage: parts of world/.git/lfs belong to root and are not writable
LFS_STORAGE = SERVER_DIRECTORY / "lfs-snapshot-storage"


def git(directory, *arguments, check=True):
    environment = {**os.environ, "GIT_LFS_SKIP_SMUDGE": "1", "GIT_TERMINAL_PROMPT": "0"}
    return subprocess.run(["git", "-c", f"lfs.storage={LFS_STORAGE}", "-C", str(directory), *arguments], check=check,
                          text=True, capture_output=True, env=environment)


def console(command):
    with open(CONSOLE_PIPE, "w") as pipe:
        pipe.write(command + "\n")


def save_world():
    """Flush the world to disk and wait until the server confirms it."""
    offset = LOG_FILE.stat().st_size
    console("save-all flush")
    for _ in range(90):
        time.sleep(1)
        with open(LOG_FILE, errors="replace") as log:
            log.seek(offset)
            if "Saved the game" in log.read():
                return
    sys.exit("The server did not confirm the save; nothing was committed.")


def create_zip(target):
    console("save-off")
    try:
        save_world()
        with zipfile.ZipFile(target, "w", zipfile.ZIP_DEFLATED, compresslevel=6) as archive:
            for root, directories, files in os.walk(WORLD_DIRECTORY):
                directories[:] = [name for name in directories if name != ".git"]
                for name in files:
                    if name != "session.lock":
                        path = Path(root) / name
                        archive.write(path, path.relative_to(SERVER_DIRECTORY))
    finally:
        console("save-on")  # always switch automatic saving back on
    with zipfile.ZipFile(target) as archive:
        if archive.testzip() is not None:
            sys.exit("world.zip is corrupt; nothing was committed.")


def prepare_worktree(directory):
    git(WORLD_DIRECTORY, "worktree", "prune")
    local = git(WORLD_DIRECTORY, "rev-parse", "--verify", "--quiet", BRANCH, check=False).returncode == 0
    remote = git(WORLD_DIRECTORY, "ls-remote", "--heads", "origin", BRANCH).stdout.strip() != ""
    if remote:
        git(WORLD_DIRECTORY, "fetch", "origin", BRANCH)
    if local:
        git(WORLD_DIRECTORY, "worktree", "add", str(directory), BRANCH)
        if remote:
            git(directory, "merge", "--ff-only", f"origin/{BRANCH}")
    elif remote:
        git(WORLD_DIRECTORY, "worktree", "add", "-b", BRANCH, str(directory), f"origin/{BRANCH}")
    else:
        git(WORLD_DIRECTORY, "worktree", "add", "--orphan", "-b", BRANCH, str(directory))


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--push", action="store_true", help="push the branch to origin")
    options = parser.parse_args()

    temporary = Path(tempfile.mkdtemp(prefix="world-snapshot-", dir="/var/tmp"))
    worktree = temporary / "worktree"
    try:
        prepare_worktree(worktree)
        (worktree / ".gitattributes").write_text("*.zip filter=lfs diff=lfs merge=lfs -text\n")
        create_zip(worktree / "world.zip")
        shutil.copy(__file__, worktree / "world_snapshot.py")
        git(worktree, "add", ".gitattributes", "world.zip", "world_snapshot.py")
        if not git(worktree, "show", ":world.zip").stdout.startswith("version https://git-lfs"):
            sys.exit("world.zip was not stored through Git LFS; nothing was committed.")
        git(worktree, "commit", "-m", f"world snapshot {datetime.now():%Y-%m-%d %H:%M}")
        size = (worktree / "world.zip").stat().st_size / 1_000_000
        print(f"Committed world.zip ({size:.0f} MB) to branch {BRANCH}.")
        if options.push:
            result = git(worktree, "push", "origin", BRANCH, check=False)
            print(result.stderr.strip())
            if result.returncode:
                sys.exit("Push failed; the commit stays in the local branch.")
        else:
            print("Not pushed. Run again with --push to upload it to GitHub.")
    except subprocess.CalledProcessError as error:
        sys.exit(f"git failed: {' '.join(error.cmd[5:])}\n{error.stderr}")
    finally:
        git(WORLD_DIRECTORY, "worktree", "remove", "--force", str(worktree), check=False)
        shutil.rmtree(temporary, ignore_errors=True)


if __name__ == "__main__":
    main()
