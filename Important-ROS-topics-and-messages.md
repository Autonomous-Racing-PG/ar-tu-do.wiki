Here you can find a collection of all important ROS topics and messages that are used in this project.

# Input
### (Gazebo) Hokuyo LIDAR

**Consider using the [urg_node package](http://wiki.ros.org/urg_node) to handle the Hokuyo LIDAR input**


The LIDAR publishes it's data to the topic
```
TODO
```
It uses a ROS-message of the type / form
```
TODO
```

### (Gazebo) Camera
TODO

### (Gazebo) IMU
TODO

### Focbox
TODO

### Gamepad
TODO

### Gazebo simulated car
In order to send control instructions to the car (simulated inside gazebo), messages have to be published on the topics:

Topics for controlling the velocity for every wheel:
```
- /racer/left_wheel_back_velocity_controller/command
- /racer/right_wheel_back_velocity_controller/command
- /racer/left_wheel_front_velocity_controller/command
- /racer/right_wheel_front_velocity_controller/command
```

Topics for contorlling orientation of the front wheels:
```
- /racer/left_steering_hinge_position_controller/command
- /racer/right_steering_hinge_position_controller/command
```

# Output
### Focbox of the real car
In order to send control instructions to the car, messages have to be published on the topic
```
TODO
```
The ROS-messages need to be of the type / form
```
TODO
```

### Car Controller
The car-controller takes instructions from the following topics
```
/set/drive_param
/command
```
The ROS-messages need to be of the type / form
```
drive_msgs::drive_param
std_msgs::String
```
More info is [here](https://github.com/Autonomous-Racing-PG/ros.package/wiki/Car-Controller)


### Gazebo simulated car
In order to send control instructions to the car (simulated inside gazebo), messages have to be published on the topic
```
TODO
```
