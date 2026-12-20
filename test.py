import torch
from diffusers import StableDiffusionPipeline
from PIL import Image
import argparse
import os
# pip install transformers
#pip install accelerate

def generate_image(prompt, output_path, model_id="runwayml/stable-diffusion-v1-5",
                   num_inference_steps=50, guidance_scale=7.5, negative_prompt=None):
    try:
        # Load the model
        pipe = StableDiffusionPipeline.from_pretrained(model_id, torch_dtype=torch.float16)

        # Move the model to GPU if available
        #device = "cuda" if torch.cuda.is_available() else "cpu"
        pipe = pipe.to("cpu")

        # Generate the image
        generator = torch.Generator(device="cpu").manual_seed(42)  # for reproducibility
        image = pipe(
            prompt,
            num_inference_steps=num_inference_steps,
            guidance_scale=guidance_scale,
            negative_prompt=negative_prompt,
            generator=generator
        ).images[0]

        # Save the image
        image.save(output_path)
        print(f"Image saved to {output_path}")

    except Exception as e:
        print(f"An error occurred: {str(e)}")

# Example usage
prompt = "A serene landscape with mountains and a lake at sunset"
output_path = "generated_image.png"

generate_image(prompt, output_path)

#python image_generator.py --prompts "A serene landscape with mountains and a lake at sunset" "A futuristic cityscape with flying cars" --output_dir my_generated_images --steps 100 --guidance_scale 8.0 --negative_prompt "blurry, bad quality"