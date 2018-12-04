The following packets have to be installed:
```
ros-kinetic-joystick-drivers
ros-kinetic-joy
```

### Steps
follow the [focbox turorial](https://github.com/Autonomous-Racing-PG/ros.package/wiki/Focbox)

then start the xbox-driver and the following nodes, each in a new terminal
```
xboxdrv
rosrun joy joy-node
rosrun auto-race-pg car_controller
rosrun auto-race-pg remote_joy
```

### Controlls
The angle can be controlled with the left Joystick, while the speed can be controlled by R2.