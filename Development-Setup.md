# Installation

We have a reference VM with all software set up, running Ubuntu 16.04. There is currently no support for ROS kinetic on Ubuntu 18.
The required software is:
* ROS kinetic ([how to install](http://wiki.ros.org/kinetic/Installation/Ubuntu))
* Gazebo Version 7 (included by ROS install from the above tutorial)

# Usage

**To start gazebo**:

    cd ros_ws
    catkin_make
    source devel/setup.zsh (oder setup.bash)
    roslaunch racer_model racer_gazebo.launch

