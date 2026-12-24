# Enkel nog voor bulkwerk: gewoon vergroten doet .github/workflows/figuren.yml. Laat ze niet samen lopen.
# Vergroot wazige figuren op de GPU van een eigen server, zie loop.sh.
#   docker build -t figuren scripts/zimaos
#   docker run -d --name figuren --restart unless-stopped --gpus all --cpus 4 --memory 6g -v <map>:/data figuren
# De container heeft geen GitHub-rechten: relay.sh pusht het resultaat.
FROM ubuntu:24.04
ENV NVIDIA_DRIVER_CAPABILITIES=all VK_ICD_FILENAMES=/etc/nvidia_egl.json PYTHONUNBUFFERED=1
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl unzip git \
      python3 python3-pil libvulkan1 libgomp1 libegl1 libgl1 libx11-6 libxext6
# NVIDIA's GLX-ingang werkt niet zonder X-server, de EGL-ingang wel.
RUN echo '{"file_format_version":"1.0.0","ICD":{"library_path":"libEGL_nvidia.so.0","api_version":"1.3"}}' > /etc/nvidia_egl.json
RUN curl -sSfL -o /tmp/r.zip https://github.com/xinntao/Real-ESRGAN/releases/download/v0.2.5.0/realesrgan-ncnn-vulkan-20220424-ubuntu.zip \
 && echo "e5aa6eb131234b87c0c51f82b89390f5e3e642b7b70f2b9bbe95b6a285a40c96  /tmp/r.zip" | sha256sum -c \
 && unzip -q /tmp/r.zip -d /opt/esr && chmod +x /opt/esr/realesrgan-ncnn-vulkan && rm /tmp/r.zip
RUN curl -sSfL https://github.com/oxipng/oxipng/releases/download/v10.2.1/oxipng-10.2.1-x86_64-unknown-linux-musl.tar.gz \
  | tar -xz -C /usr/local/bin --strip-components=1 --wildcards '*/oxipng'
COPY loop.sh /loop.sh
CMD ["bash", "/loop.sh"]
