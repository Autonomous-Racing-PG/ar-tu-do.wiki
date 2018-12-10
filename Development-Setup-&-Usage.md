# Installation

We use a Ubuntu 16.04 native installation. See [this](https://github.com/Autonomous-Racing-PG/ros.package/wiki/Setting-up-Ubuntu-16.04-for-development) for details on how to set it up.

# Usage

This page should describe behaviour on the `master` branch.

## To start gazebo

    cd ros_ws
    catkin_make
    source devel/setup.zsh (or setup.bash)
    roslaunch launch/gazebo_car-teleop.launch