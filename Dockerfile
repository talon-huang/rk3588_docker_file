FROM --platform=linux/arm64 arm64v8/ubuntu:jammy
ENV DEBIAN_FRONTEND=noninteractive
RUN ln -fs /usr/share/zoneinfo/Asia/Shanghai /etc/localtime && echo "Asia/Shanghai" > /etc/timezone
RUN apt update && apt install -y locales
RUN apt install -y vim net-tools --fix-missing
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
RUN apt install -y curl gnupg2 lsb-release
RUN curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key -o /usr/share/keyrings/ros-archive-keyring.gpg
RUN echo "deb [arch=arm64 signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu jammy main" > /etc/apt/sources.list.d/ros2.list
RUN apt update && apt install -y ros-humble-ros-base
RUN apt install -y python3-colcon-common-extensions --fix-missing
RUN apt install -y python3-vcstool libpcl-dev --fix-missing
RUN apt install -y ros-humble-pluginlib ros-humble-realtime-tools ros-humble-controller-interface ros-humble-generate-parameter-library libgoogle-glog-dev ros-humble-yaml-cpp-vendor libyaml-cpp-dev ros-humble-xacro --fix-missing
RUN apt install -y ros-humble-controller-manager ros-humble-ros2-control ros-humble-ros2-controllers --fix-missing
RUN echo "source /opt/ros/humble/setup.bash" >> /etc/profile
RUN echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc

COPY ./motion /home优化完补全代码
