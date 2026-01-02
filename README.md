# OS Dev Toolchain Builder

A Bash script to automatically download, compile, and install the GCC Cross-Compiler (`x86_64-elf-gcc`) and Binutils.

## Usage

1. **Install Dependencies (Ubuntu/Debian):**
   ```bash
   sudo apt install build-essential bison flex libgmp3-dev libmpc-dev libmpfr-dev texinfo

2. **Run the script:**
   ```bash
   chmod +x build_toolchain.sh
   ./build_toolchain.sh

3. **Add to PATH:**
   After the script finishes, add this into `.bashrc` or `.zshrc`:
   ```bash
   export PATH="$HOME/Documents/Projects/osdev/cross/bin:$PATH"
