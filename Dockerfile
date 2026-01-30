# Flux Fill Inpainting - RunPod Serverless Worker
# Based on official runpod/worker-comfyui

FROM runpod/worker-comfyui:5.7.1-base

# Download diffusion model (Flux Fill with OneReward - fp8 quantized, ~12GB)
RUN comfy model download \
    --url https://huggingface.co/Comfy-Org/OneReward_repackaged/resolve/main/split_files/diffusion_models/flux.1-fill-dev-OneReward-transformer_fp8.safetensors \
    --relative-path models/diffusion_models \
    --filename flux.1-fill-dev-OneReward-transformer_fp8.safetensors

# Download VAE (~335MB)
RUN comfy model download \
    --url https://huggingface.co/Comfy-Org/Lumina_Image_2.0_Repackaged/resolve/main/split_files/vae/ae.safetensors \
    --relative-path models/vae \
    --filename ae.safetensors

# Download text encoders (CLIP L + T5-XXL, ~10GB total)
# NOTE: These go in text_encoders, not clip
RUN comfy model download \
    --url https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/clip_l.safetensors \
    --relative-path models/text_encoders \
    --filename clip_l.safetensors

RUN comfy model download \
    --url https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/t5xxl_fp16.safetensors \
    --relative-path models/text_encoders \
    --filename t5xxl_fp16.safetensors

# Download LoRA for object removal (optional but included, ~100MB)
RUN comfy model download \
    --url https://huggingface.co/lrzjason/ObjectRemovalFluxFill/resolve/main/removal_timestep_alpha-2-1740.safetensors \
    --relative-path models/loras \
    --filename removal_timestep_alpha-2-1740.safetensors
