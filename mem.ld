SECTIONS
{
	/* map to origin, but we will write @ 8k on mmc */
	. = 0x0000;
	.start    : { *(.start) }
	.text     : { *(.text) }
}
