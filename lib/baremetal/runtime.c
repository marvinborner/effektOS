#ifndef EFFEKT_RUNTIME_C
#define EFFEKT_RUNTIME_C

__attribute__((noreturn)) void exit(int status)
{
	(void)status;
	hcf();
}

void c_io_print(struct Pos text)
{
	erasePositive(text);
}

void c_io_println(struct Pos text)
{
	erasePositive(text);
}

__attribute__((cold, noreturn)) void hole(const char *message)
{
	(void)message;
	hcf();
}

__attribute__((cold, noreturn)) void duplicated_prompt(void)
{
	hcf();
}

__attribute__((cold, noreturn)) void unmatched_tag(void)
{
	hcf();
}

#endif
