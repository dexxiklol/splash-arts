# Splash arts

The splash arts of Dead by Daylight, named after their chapters.

**To get them all:** download
[`splash-arts.zip`](https://github.com/dexxiklol/splash-arts/releases/latest/download/splash-arts.zip), 2 MB with a small
copy of each picture. The full ones are in [`images`](images).

**To add one:**

1. Put the picture into [`images`](images), as a PNG. The game shows it with 800 × 450 pixels, so it doesn't need more.
2. Write its chapter into [`images/chapters.yml`](images/chapters.yml), which starts with the newest one.

Within a minute, GitHub makes both files anew: the one above, and [`previews.zip`](previews.zip) with the same small copies
and a list of the chapters, so showing them all takes a download of 2 MB instead of 36 MB. The program that does it is in
[`packer`](packer) and written in [Rattle](https://github.com/anthropics/rattle). On your own computer, `packer/run.sh` runs
it.

**The Rattle compiler** is here too, as a [package](https://github.com/dexxiklol/splash-arts/pkgs/container/rattle).
[`rattle`](rattle) says how to use it.

The pictures belong to Behaviour Interactive and the owners of the licensed characters. This is a fan project and not
official.
