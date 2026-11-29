/*
 * Exercise 5: Role of the Linker - file 2
 * Only declares hello(); the linker connects this call
 * to the definition in file1.c.
 */
void hello();

int main() {
    hello();
    return 0;
}
