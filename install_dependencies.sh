#!/bin/bash

echo "Installing mapping dependencies..."

sudo apt-get update
sudo apt-get install -y \
    ros-$ROS_DISTRO-pcl-ros \
    ros-$ROS_DISTRO-pcl-conversions \
    ros-$ROS_DISTRO-libpcl-all-dev \
    ros-$ROS_DISTRO-rviz \
    ros-$ROS_DISTRO-rosbag

echo "Dependencies installed."
