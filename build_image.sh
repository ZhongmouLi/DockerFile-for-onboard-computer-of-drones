# Set image name and tag
IMAGE_NAME="ardupilot_onboard"
TAG="latest"

# Print information
echo "Building Docker image: $IMAGE_NAME:$TAG"
echo "---------------------------------------------"
docker build -t $IMAGE_NAME:$TAG . -f Dockerfile_Ardupilot



# docker run --privileged --rm tonistiigi/binfmt --install all
# cat /proc/sys/fs/binfmt_misc/qemu-arm | grep flags
