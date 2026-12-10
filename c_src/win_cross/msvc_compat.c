#include <stdint.h>
#include <stdlib.h>

int _fltused = 1;
uintptr_t __security_cookie = (uintptr_t)0x00002B992DDFA232ULL;

void __cdecl __security_check_cookie(uintptr_t cookie) {
    if (cookie != __security_cookie) {
        abort();
    }
}

void __cdecl __report_rangecheckfailure(void) {
    abort();
}

int __cdecl __GSHandlerCheck(void *record, void *frame, void *ctx, void *disp) {
    (void)record;
    (void)frame;
    (void)ctx;
    (void)disp;
    return 1;
}
