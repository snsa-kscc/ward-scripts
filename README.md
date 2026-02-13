# AVIF Converter for macOS

Easy-to-use AVIF image converter for macOS. No Homebrew or MacPorts required!

## What This Does

- Installs `libavif` command-line tools (`avifenc` and `avifdec`)
- Creates a double-clickable converter app on your Desktop
- Converts PNG, JPG, and JPEG images to AVIF format
- Optionally resizes images while converting
- Supports batch conversion of entire folders

## Quick Install

Open Terminal and run:

```bash
curl -fsSL https://raw.githubusercontent.com/snsa-kscc/ward-scripts/main/install.sh | bash
```

You'll be prompted for your password once to install the tools.

## What You Get

After installation, you'll have:

1. **Command-line tools** (`avifenc` and `avifdec`) available system-wide
2. **`convert-to-avif.command`** file on your Desktop - just double-click it!

## How to Use

### Option 1: Desktop Converter (Easiest)

1. Double-click `convert-to-avif.command` on your Desktop
2. Enter (or drag-and-drop) the folder containing your images
3. Choose optional settings:
   - Maximum dimension (for resizing)
   - Quality settings (lower = better quality, larger file)
4. Converted images appear in an `export` folder

### Option 2: Command Line

Convert a single image:

```bash
avifenc input.png output.avif
```

Convert with quality settings:

```bash
avifenc --min 25 --max 35 input.jpg output.avif
```

## Requirements

- macOS (any recent version)
- No Homebrew or MacPorts needed
- No manual compilation required

## What is AVIF?

AVIF is a modern image format that provides:

- Better compression than JPEG and PNG
- Support for transparency (like PNG)
- Smaller file sizes with same or better quality
- Wide browser support (Chrome, Firefox, Safari, Edge)

## Uninstall

To remove the tools:

```bash
sudo rm /usr/local/bin/avifenc
sudo rm /usr/local/bin/avifdec
rm ~/Desktop/convert-to-avif.command
```

## Credits

- Built with [libavif](https://github.com/AOMediaCodec/libavif) v1.3.0
- Uses pre-built binaries from the official libavif releases

## License

MIT License - feel free to use and modify!
