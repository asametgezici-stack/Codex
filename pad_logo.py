from PIL import Image

def pad_image(input_path, output_path, ratio=1.5):
    try:
        img = Image.open(input_path)
        img = img.convert("RGBA")
        
        # Calculate new size
        width, height = img.size
        new_width = int(width * ratio)
        new_height = int(height * ratio)
        
        # Create new transparent background
        new_img = Image.new('RGBA', (new_width, new_height), (0, 0, 0, 0))
        
        # Center the original image
        x_offset = (new_width - width) // 2
        y_offset = (new_height - height) // 2
        
        new_img.paste(img, (x_offset, y_offset), img)
        
        new_img.save(output_path, "PNG")
        print(f"Created padded image at {output_path}")
        
    except Exception as e:
        print(f"Error padding image: {e}")

if __name__ == "__main__":
    pad_image(
        r'c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\assets\images\logo1.png',
        r'c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\assets\images\logo1_padded.png',
        ratio=1.6  # 1.6x larger box = logo is smaller relative to box
    )
