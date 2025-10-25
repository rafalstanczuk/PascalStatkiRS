#!/bin/bash
#============================================================
# StatkiRS Compilation Script
# Compiles the reconstructed Battleship game
#
# Original: Rafał Stańczuk (stanczuk.rafal@gmail.com - old contact rafalsrs@wp.pl) - June 3, 2003
# Reconstruction based on disassembly analysis
#============================================================

echo "========================================"
echo "StatkiRS - Battleship Game Compilation"
echo "========================================"

# Check if Free Pascal is installed
if ! command -v fpc &> /dev/null; then
    echo "Free Pascal Compiler (fpc) not found!"
    echo "Install with: sudo apt install fpc  # Ubuntu/Debian"
    echo "Or: sudo dnf install fpc            # Fedora"
    echo "Or: sudo pacman -S fpc              # Arch Linux"
    exit 1
fi

echo "Free Pascal Compiler found: $(fpc -i)"
echo ""

# Compile the complete implementation
echo "Compiling StatkiRS (complete screenshot-accurate implementation)..."
fpc -oStatkiRS StatkiRS.pas
if [ $? -eq 0 ]; then
    echo "✓ StatkiRS compiled successfully"
    ls -la StatkiRS
else
    echo "✗ StatkiRS compilation failed"
fi

echo ""
echo "========================================"
echo "Compilation complete!"
echo ""
echo "To run the game:"
echo "  ./StatkiRS              # Complete screenshot-accurate implementation"
echo ""
echo "For best experience, run in DOSBox:"
echo "  dosbox -c \"mount c $(pwd)\" -c \"c:\" -c \"StatkiRS.exe\""
echo ""
echo "Or use the provided script:"
echo "  ./run_in_dosbox.sh  # Runs the complete implementation"
echo ""
echo "Note: Modern systems may need Graph unit for BGI support"
echo "========================================"
