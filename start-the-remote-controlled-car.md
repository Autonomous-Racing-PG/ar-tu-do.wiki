the following packets have to be installed:
```
ros-kinetic-joystick-drivers
```

### steps
- TODO starr focbox
start the xbox-driver and the following nodes in a new terminal
```
xboxdrv
rosrun joy joy-node
rosrun auto-race-pg car_controller
rosrun auto-race-pg remote_car
```