
# Set image name and tag
IMAGE_NAME="px4_onboard"
TAG="latest"

# Print information
echo "Building Docker image: $IMAGE_NAME:$TAG"
echo "---------------------------------------------"
docker build -t $IMAGE_NAME:$TAG . -f Dockerfile_PX4



# docker run --privileged --rm tonistiigi/binfmt --install all
# cat /proc/sys/fs/binfmt_misc/qemu-arm | grep flags
