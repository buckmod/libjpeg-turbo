http_archive(
    name = "source",
    urls = ["https://codeload.github.com/libjpeg-turbo/libjpeg-turbo/tar.gz/refs/tags/3.2.2"],
    sha256 = "4472c52069c5e42ceb073ecf56cfb88c832227c7e04a6d2b53fe32cd47c7e4d9",
    strip_prefix = "libjpeg-turbo-3.2.2",
    type = "tar.gz",
    sub_targets = {
        "jcstest": ["src/jcstest.c"],
        "unit": ["src/tjunittest.c", "src/tjutil.c", "src/md5/md5.c", "src/md5/md5hl.c"],
        "src": ["src"],
    },
    visibility = ["//tests:"],
)

cxx_genrule(
    name = "build",
    srcs = ["build.sh"],
    cmd = """bash "$SRCDIR/build.sh" "$(location :source)" "$OUT" $(cc) $(ar) $(cppflags) $(cflags)""",
    outs = {
        "headers": ["include"],
        "internal": ["internal"],
        "jpeg": ["lib/libjpeg.a"],
        "jpeg_so": ["lib/libjpeg.so.62"],
        "turbojpeg": ["lib/libturbojpeg.a"],
        "turbojpeg_so": ["lib/libturbojpeg.so.0"],
    },
    visibility = ["//tests:"],
)

prebuilt_cxx_library(
    name = "jpeg",
    header_dirs = [":build[headers]"],
    static_lib = ":build[jpeg]",
    static_pic_lib = ":build[jpeg]",
    shared_lib = ":build[jpeg_so]",
    soname = "libjpeg.so.62",
    visibility = ["PUBLIC"],
)

prebuilt_cxx_library(
    name = "turbojpeg",
    header_dirs = [":build[headers]"],
    static_lib = ":build[turbojpeg]",
    static_pic_lib = ":build[turbojpeg]",
    shared_lib = ":build[turbojpeg_so]",
    soname = "libturbojpeg.so.0",
    visibility = ["PUBLIC"],
)
