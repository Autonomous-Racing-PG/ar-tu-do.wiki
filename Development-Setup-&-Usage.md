# Installation

We have a reference VM with all software set up, running Ubuntu 16.04. There is currently no support for ROS kinetic on Ubuntu 18.
The required software is:
* ROS kinetic ([how to install](http://wiki.ros.org/kinetic/Installation/Ubuntu))
* Gazebo Version 7 (included by ROS install from the above tutorial)

# Usage

This page should describe behaviour on the `master` branch.

## To start gazebo

    cd ros_ws
    catkin_make
    source devel/setup.zsh (or setup.bash)
    roslaunch racer_model racer_gazebo.launch

## Create manual steering commands:

    TODO: this no longer works
    rostopic pub /cmd_vel geometry_msgs/Twist '[speed, 0.0, 0.0]' '[0.0, 0.0, angle]'

_TODO edit after here. Tutorial on how to start the car is [here](https://github.com/Autonomous-Racing-PG/ros.package/wiki/Start-the-remote-controlled-car)_

## Use the keyboard controller:

   TODO, not yet merged (?)

## Use a gamepad:

One time setup:

    cd ros.package/scripts
    ./install_joy.sh

To run:

    TODO: this no longer works
    roslaunch dev.launch