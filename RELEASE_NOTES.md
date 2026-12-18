# docker-nctests Release Notes

## v1.14.0 - 2026-12-18
* Build 26.04.wif by @@WardF in https://github.com/Unidata/docker-nctests/pull/27
    * Fix issue observed between `cmake` and `mpicc` configurations.
    * Bumped base image to `Ubuntu 26.04`.

## v1.13.5 - 2026-03-20

* Added RELEASE_NOTES.md
* Reverted to `Ubuntu 24.04` to avoid a gcc issue.