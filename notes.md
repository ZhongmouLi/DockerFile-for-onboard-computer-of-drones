PX4 docker image
1. run `build_px4_image.sh`
2. compress docker images and send to the onboard computer
    ```bash
        docker save px4_onboard:latest | gzip > px4_onboard.tar.gz
    ```
    send with ssh
    ```bash
        scp -r ./px4_onboard.tar.gz raico@ip:/home/raico/docker_image
    ```
3. unzip on the onboard computer
    ```bash
        gunzip px4_onboard.tar.gz
        docker load <px4_onboard.tar
    ```
4. in the container run
    ```bash
        MicroXRCEAgent udp4 -p 8888
    ```    


PX4 settings
1. Use QGroundControl set
    - `UXRCE_DDS_CFG=Ethernet`
    - `UXRCE_DDS_DOMAIN_ID=0`
    - `UXRCE_DDS_AG_IP` the int form of the IP address of onboard computer
