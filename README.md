# Basic Forks and C Style Development

CSE233 Operating Systems, Assignment 2. It is based on **Lab 5: Process Management** and covers creating processes with `fork()`, controlling processes from the shell, and the roles of the **linker** and the **loader**.

## Project Structure

| File | Lab exercise | Description |
|------|--------------|-------------|
| `process_creation.c` | Exercise 1 | Creates a child process with `fork()`; parent and child print their PIDs |
| `process_control.sh` | Exercises 2–4 | Starts `sleep 300` in the background, pauses/resumes it with `kill -STOP`/`-CONT`, then stops it with `kill` |
| `file1.c`, `file2.c` | Exercise 5 | Two files linked together: `file2.c` calls `hello()` defined in `file1.c` |
| `simple_program.c` | Exercise 6 | Simple program whose shared libraries are inspected with `ldd` |
| `answers.txt` | – | Explanation of every example, plus the jobs of the linker and loader |
| `Makefile` | – | Builds and runs everything |

## Requirements

- Linux (or WSL on Windows)
- `gcc`: `sudo apt install gcc`
- `make`: `sudo apt install make`
- `ldd`: comes pre-installed

## Installation

```bash
git clone https://github.com/zeyad866/os-assignment211.git
cd <your-repo>
make
```

## Usage

| Command | What it does |
|---------|--------------|
| `make` | Compiles all programs |
| `make run` | Runs all programs and `ldd simple_program` |
| `make processes` | Runs the process start/stop/pause/resume demo (Exercises 2–4) |
| `make clean` | Removes executables and object files |

You can also run each program on its own:

```bash
./process_creation
./output_program
./simple_program
ldd simple_program
```

## Example Output

```
$ ./process_creation
This is the parent process. PID: 400
This is the child process. PID: 401

$ ./output_program
Hello from file1!

$ ldd simple_program
	linux-vdso.so.1 (0x00007f31b5314000)
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f31b5000000)
	/lib64/ld-linux-x86-64.so.2 (0x00007f31b5316000)
```

PIDs, addresses and the order of the parent/child lines will differ on your machine.

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

## License

[MIT](LICENSE)
