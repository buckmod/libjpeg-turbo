#include <cstddef>
#include <cstdio>
#include <jpeglib.h>
#include <cstdlib>

int main() {
    jpeg_compress_struct c{};
    jpeg_error_mgr errors{};
    c.err = jpeg_std_error(&errors);
    jpeg_create_compress(&c);
    unsigned char* out = nullptr;
    unsigned long length = 0;
    jpeg_mem_dest(&c, &out, &length);
    c.image_width = c.image_height = 1;
    c.input_components = 3;
    c.in_color_space = JCS_RGB;
    jpeg_set_defaults(&c);
    jpeg_start_compress(&c, TRUE);
    unsigned char pixel[] = {1, 2, 3};
    JSAMPROW row = pixel;
    jpeg_write_scanlines(&c, &row, 1);
    jpeg_finish_compress(&c);
    const bool ok = length > 2 && out[0] == 0xff && out[1] == 0xd8;
    std::free(out);
    jpeg_destroy_compress(&c);
    return !ok;
}
