// modified from limine/test/limine (Mintsuki, BSD)

#define REQUEST __attribute__((section(".limine_requests")))
#define PACKED __attribute__((packed))

__attribute__((noreturn)) void hcf(void)
{
	__asm__ volatile("cli");
	for (;;) {
		__asm__ volatile("hlt");
	}
}

#include "../limine.h"

REQUEST static volatile struct limine_memmap_request memmap_request = {
	.id = LIMINE_MEMMAP_REQUEST_ID,
	.revision = 0,
	.response = 0
};

REQUEST static volatile struct limine_module_request module_request = {
	.id = LIMINE_MODULE_REQUEST_ID,
	.revision = 0,
	.response = 0
};

REQUEST static volatile struct limine_stack_size_request stack_size_request = {
	.id = LIMINE_STACK_SIZE_REQUEST_ID,
	.revision = 0,
	.response = 0,
	.stack_size = 0x8000000 // 128MB
};

#define STB_SPRINTF_IMPLEMENTATION
#define STB_SPRINTF_DECORATE(name) name
#include "stb_sprintf.h"

#include "heap.c"
#include "memory.c"

#define _MALLOC_H 1
#include "types.c"
#include "bytearray.c"

#include "runtime.c"

#include "filesystem.c"
#include "x86/interrupts.c"

#include "../shared/ui/truetype.c" // TODO: probably wrong place

extern void enable_sse(void);
extern void effektMain(void);

void kmain(void);
void kmain(void)
{
	enable_sse();
	memory_init();

	effektMain();
	while (1)
		__asm__ volatile("hlt");
}
