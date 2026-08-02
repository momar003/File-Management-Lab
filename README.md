# File Management Lab

## Objective

The purpose of this lab was to practice file management operations in Assembly language. The program creates a text file named `quotes.txt`, writes two quotes to it, moves the file position to the end using `sys_lseek`, and appends two additional quotes.

## Challenges Encountered

One challenge was understanding how Linux system calls use registers. Each system call required placing the correct values in the EAX, EBX, ECX, and EDX registers. I also had to understand how the file descriptor returned by `sys_open` was saved and reused for writing, seeking, and closing the file.

Another challenge was using `sys_lseek` correctly. I placed system call number 19 in EAX, the file descriptor in EBX, an offset of 0 in ECX, and 2 in EDX to move the file position to the end. After moving to the end of the file, the program used `sys_write` to append the final two quotes.

I also included error checks after opening, writing, and seeking so that the program exits with an error status if an operation fails.

## Files Submitted

* `file_management.asm`
* `README.md`

The files `file_management.o`, `file_management`, and `quotes.txt` are generated when the program is assembled or executed and do not need to be uploaded unless requested by the professor.

## Expected Output

The generated `quotes.txt` file should contain:

To be, or not to be, that is the question.

A fool thinks himself to be wise, but a wise man knows himself to be a fool.

Better three hours too soon than a minute too late.

No legacy is so rich as honesty.
