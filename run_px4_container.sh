# !/bin/bash 
#
#
IMAGE_NAME="px4_onboard"
CONTAINER_NAME="px4_onboard"

docker run -it --rm \
  --name "${CONTAINER_NAME}" \
  --network host \
  --privileged \
  "${IMAGE_NAME}" bash

