FROM --platform=linux/arm64 arm64v8/ubuntu:jammy

ENV DEBIAN_FRONTEND=noninteractive

# 设置时区
RUN ln -fs /usr/share/zoneinfo/Asia/Shanghai /etc/localtime && echo "Asia/Shanghai" > /etc/timezone

# 更新包列表并安装基础工具
RUN apt update && apt install -y \
    locales vim net-tools --fix-missing

# 生成UTF-8本地化环境
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8

# 安装curl, gnupg等基础依赖
RUN apt install -y curl gnupg2 lsb-release

# 添加ROS2的GPG密钥
RUN curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key -o /usr/share/keyrings/ros-archive-keyring.gpg

# 添加ROS2源
RUN echo "deb [arch=arm64 signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu jammy main" > /etc/apt/sources.list.d/ros2.list

# 安装ROS2基础包和其他依赖
RUN apt update && apt install -y \
    ros-humble-ros-base \
    python3-colcon-common-extensions \
    python3-vcstool \
    libpcl-dev \
    ros-humble-pluginlib \
    ros-humble-realtime-tools \
    ros-humble-controller-interface \
    ros-humble-generate-parameter-library \
    libgoogle-glog-dev \
    ros-humble-yaml-cpp-vendor \
    libyaml-cpp-dev \
    ros-humble-xacro \
    ros-humble-controller-manager \
    ros-humble-ros2-control \
    ros-humble-ros2-controllers --fix-missing

# 配置环境变量，确保每次都加载
RUN echo "source /opt/ros/humble/setup.bash" >> /etc/profile
RUN echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc

# 复制你的项目文件夹到/home
COPY ./motion /home

# 设置工作目录
WORKDIR /home

