#!/bin/bash

# Script to install libavif tools on macOS
# Downloads pre-built binaries and installs them to /usr/local/bin

set -e  # Exit on any error

echo "📦 Downloading libavif macOS binaries..."
curl -L -o /tmp/libavif-macos.zip https://github.com/AOMediaCodec/libavif/releases/download/v1.3.0/macOS-artifacts.zip

echo "📂 Extracting archive..."
unzip -q /tmp/libavif-macos.zip -d /tmp/libavif-extracted

echo "🔒 Installing binaries to /usr/local/bin (you'll be prompted for your password)..."
sudo cp /tmp/libavif-extracted/avifenc /usr/local/bin/
sudo cp /tmp/libavif-extracted/avifdec /usr/local/bin/
sudo chmod +x /usr/local/bin/avifenc
sudo chmod +x /usr/local/bin/avifdec

echo "🧹 Cleaning up..."
rm /tmp/libavif-macos.zip
rm -rf /tmp/libavif-extracted

echo ""
echo "✅ Installation complete!"
echo ""
echo "🧪 Verifying installation..."
echo ""

if command -v avifenc &> /dev/null; then
    echo "✓ avifenc found:"
    avifenc --version
else
    echo "❌ avifenc not found in PATH"
fi

echo ""

if command -v avifdec &> /dev/null; then
    echo "✓ avifdec found:"
    avifdec --version
else
    echo "❌ avifdec not found in PATH"
fi

echo ""
echo "📝 Creating convert-to-avif.command on your Desktop..."

# Create the conversion script
cat > ~/Desktop/convert-to-avif.command << 'CONVEOF'
#!/bin/bash
# Prompt for input directory
echo "Enter the input directory (or drag and drop it here):"
read -r input_dir
# Remove quotes if present (from drag and drop)
input_dir="${input_dir//\'/}"
input_dir="${input_dir//\"/}"
# Trim whitespace
input_dir="$(echo "$input_dir" | xargs)"
# Check if directory exists
if [ ! -d "$input_dir" ]; then
    echo "Error: Directory does not exist: $input_dir"
    exit 1
fi
# Prompt for max dimension
echo "Enter maximum width or height in pixels (press Enter to skip resizing):"
read -r max_dimension
# Prompt for quality settings
echo ""
echo "AVIF Quality Settings (lower = better quality, larger file):"
echo "Enter minimum quality value (default: 25):"
read -r min_quality
echo "Enter maximum quality value (default: 35):"
read -r max_quality
# Use defaults if empty
if [ -z "$min_quality" ]; then
    min_quality=25
fi
if [ -z "$max_quality" ]; then
    max_quality=35
fi
# Create export directory
export_dir="$input_dir/export"
mkdir -p "$export_dir"
echo ""
echo "Converting images in: $input_dir"
if [ -n "$max_dimension" ]; then
    echo "Maximum dimension: ${max_dimension}px"
else
    echo "Resizing: disabled (original size)"
fi
echo "Quality range: $min_quality-$max_quality"
echo "Output directory: $export_dir"
echo ""
# Find all PNG, JPG, JPEG files recursively
find "$input_dir" -type f \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" \) | while read -r file; do
    # Get filename and prepare output
    basename="$(basename "$file")"
    output="$export_dir/$(echo "$basename" | sed -E 's/\.(png|jpe?g)$/\.avif/i')"
    
    echo "Converting: $basename"
    
    # Determine input file for avifenc
    if [ -n "$max_dimension" ]; then
        # Resize with sips to temporary PNG
        temp_file="$export_dir/resized_temp.png"
        sips -Z "$max_dimension" "$file" --out "$temp_file" > /dev/null 2>&1
        input_file="$temp_file"
    else
        # Use original file
        input_file="$file"
    fi
    
    # Convert to AVIF
    avifenc --min "$min_quality" --max "$max_quality" --minalpha "$min_quality" --maxalpha "$max_quality" "$input_file" "$output"
    
    # Clean up temp file if it exists
    if [ -n "$max_dimension" ]; then
        rm "$temp_file"
    fi
    
    echo "✓ Done"
    echo ""
done
echo "Conversion complete!"
CONVEOF

# Make it executable
chmod +x ~/Desktop/convert-to-avif.command

echo "✅ convert-to-avif.command created on your Desktop!"
echo ""
echo "🎉 Done! You can now:"
echo "   1. Use 'avifenc' and 'avifdec' commands in Terminal"
echo "   2. Double-click 'convert-to-avif.command' on your Desktop to convert images"
