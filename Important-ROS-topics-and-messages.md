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
/set/speed
/set/angle
```
The ROS-messages need to be of the type / form
```
std_msg::Float64 (-1 to 1)
```

### Gazebo simulated car
In order to send control instructions to the car (simulated inside gazebo), messages have to be published on the topic
```
TODO
```
