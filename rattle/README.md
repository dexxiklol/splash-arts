# The Rattle compiler

[Rattle](https://github.com/anthropics/rattle) is a programming language by Anthropic, much like Rust. It is published as
source only, and building its compiler takes four to six hours. So here is a finished one as a
[package](https://github.com/dexxiklol/splash-arts/pkgs/container/rattle), with the standard library. It needs x86-64 Linux
on a processor with AVX2.

This makes the program `hello` out of `hello.rt` in the current folder:

```sh
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD:/work" ghcr.io/dexxiklol/rattle \
    build --unproved --crate-name hello --output hello \
    --library-crates core,os,access,heap,global,alloc,std \
    core=/library/core/src/lib.rt \
    os=/library/os/src/lib.rt,core \
    access=/library/access/src/lib.rt,core,os \
    heap=/library/heap/src/lib.rt,core,access,os \
    global=/library/global/src/lib.rt,core \
    alloc=/library/alloc/src/lib.rt,core,global \
    std=/library/std/src/lib.rt,core,access,alloc,global,heap,os \
    hello=hello.rt,core,std
```

`--unproved` means that it doesn't check any proofs. For those, you need all of Rattle's source.

This is not an official build. It comes from [rattle-prebuilt](https://github.com/Abreto/rattle-prebuilt), was made from
[this version](https://github.com/anthropics/rattle/tree/3237c1496bb7566637d2bacf51c67d8c984d4e56) without changes, and
[`get.sh`](get.sh) checks that it is the right file. Rattle is under the Apache License 2.0. The licenses of everything in it
are in the package too, in `/notices`.
