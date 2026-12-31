# buckmod/libjpeg-turbo

Use `jpeg//:jpeg` for the libjpeg API (ABI 62) or `jpeg//:turbojpeg` for
the TurboJPEG API. The upstream CMake build supplies the generated headers
and SIMD implementations. Install CMake, Ninja and, on x86-64, NASM.

Tests exercise the upstream jcstest and tjunittest programs, including
YUV, lossless and 12-bit paths. Each file-producing test runs in its own
temporary directory.

## Use the port

Add the exact release to your project's `deps` and use the selected target
in a Buck2 dependency list.

```python
deps = {"jpeg": "buckmod/libjpeg-turbo@3.2.2.1"}
```

Buck2 downloads the [upstream sources](https://codeload.github.com/libjpeg-turbo/libjpeg-turbo/tar.gz/refs/tags/3.2.2) and checks the
SHA-256 in `BUCK`. The consuming workspace provides the C/C++ and genrule
toolchains. Use a native little-endian Linux x86-64 or AArch64 host with
a recent Clang or GCC and GNU binutils.

## Verify

Install DotSlash. The standalone workspace uses the compiler under
`/usr/bin`. The consumer test checks public targets and the ELF dependencies
of static and shared links in a separate workspace.

```sh
./buck2 mod check
for compiler in clang gcc; do
    ./buck2 test //tests: -c cxx.compiler=$compiler
    tests/consumer.sh "$compiler"
done
```
