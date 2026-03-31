# !/bin/bash 
#
#
IMAGE_NAME="px4_onboard"
CONTAINER_NAME="px4_onboard"

docker run -it --rm \
  --name "${CONTAINER_NAME}" \
  --network host \
  -e ROS_DOMAIN_ID=0 \
  --privileged \
  "${IMAGE_NAME}" bash

