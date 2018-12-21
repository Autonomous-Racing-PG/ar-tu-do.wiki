This page is a comprehensive list of the most important packages, nodes and messages of this project.

This is a representation of the current setup (dashed nodes are external, dotted "nodes" are informal/not nodes):

[[/images/node_graph/node_graph.svg|node graph]]

## Package: autonomous

The "autonomous" package contains all code related to autonomous operation of the car.

Contains no important nodes (yet).

## Package: car_control

The "car_control" package relays the drive commands to the physical car.

### Node: car_controller

This node takes abstract drive commands and translates them for the physical car/FOCBOX.
```
Input:
    /set/drive_param 
        Desc: Desired velocity and angle
        Type: drive_param
    /command
        Desc: Has two possible values: 
            "go" for normal operation and 
            "stop" for emergency brake
        Type: string
        
Output:
    /commands/motor/speed 
        Desc: FOCBOX topic for velocity
        Type: Float64
        Unit: ??? (rpm?)
        Range: 500 to 15000
    /commands/servo/position
        Desc: FOCBOX topic for angle
        Type: Float64
        Unit: ??? (unitless?)
        Range: 0 to 1
```

## Package: drive_msgs

The "drive_msgs" package contains the necessary ROS messages for the F1/10 project.

### Message: drive_param

This message describes the velocity and angle that the physical/simulated car should attain.
For the velocity, 0 means the car rests and 1 and -1 are the fastest forward and reverse velocities.
For the steering angle, 0 means the car drives straight and 1 and -1 are the sharpest turning angles possible (~30°).
```
velocity:
    Type: Float64
    Unit: relative
    Range: -1 to 1
angle:
    Type: Float64
    Unit: relative
    Range: -1 to 1
```

## Package: external_packages/vesc (external)

The "vesc" package communicates with the FOCBOX.

### Node: vesc_driver_node

This node is responsible for controlling the FOCBOX.

```
Input:
    /commands/motor/speed 
        Desc: FOCBOX topic for velocity
        Type: Float64
        Unit: ??? (rpm?)
        Range: ??? (hard limits here)
    /commands/servo/position
        Desc: FOCBOX topic for angle
        Type: Float64
        Unit: ??? (unitless?)
        Range: 0 to 1

Output:
    ???
```

## Package: simulation/racer_control

The "racer_control" package relays the drive commands to the simulated Gazebo car.

### Node: drive_param_converter

This node takes abstract drive commands and translates them for the simulated car/joint controllers.

```
Input:
    /set/drive_param
        Desc: Desired velocity and angle
        Type: drive_param

Output:
    /racer/left_wheel_back_velocity_controller/command
        Desc: Velocity of the left back wheel
        Type: Float64
        Unit: ???
    /racer/right_wheel_back_velocity_controller/command
        Desc: Velocity of the right back wheel
        Type: Float64
        Unit: ???
    /racer/left_wheel_front_velocity_controller/command
        Desc: Velocity of the left front wheel
        Type: Float64
        Unit: ???
    /racer/right_wheel_front_velocity_controller/command
        Desc: Velocity of the right front wheel
        Type: Float64
        Unit: ???
    /racer/left_steering_hinge_position_controller/command
        Desc: Angle of the left front wheel
        Type: Float64
        Unit: ???
    /racer/right_steering_hinge_position_controller/command
        Desc: Angle of the right front wheel
        Type: Float64
        Unit: ???
```

## Package: simulation/racer_description

The "racer_description" package contains a model of the racing car.

The simulation of the car includes the following topics:

```
Output:
    /racer/camera1/image_raw
        Desc: Image of the (simulated) camera
        Type: ???
    /racer/laser/scan
        Desc: Output of the LIDAR
        Type: ???
```

## Package: simulation/racer_world

The "racer_world" package contains launch files for the simulation of the car.

Contains no important nodes.

## Package: teleoperation

The "teleoperation" package contains code for manual control of the car.

### Node: joy (external)

This node converts physical joystick operation into a ROS topic.

```
Input:
    <physical joystick operation>

Output:
    joy
        Desc: Joystick commands
        Type: sensor_msgs/joy
```

### Node: joystick_controller

This node reads joystick commands and translates them to car commands.

```
Input:
    joy
        Desc: Joystick commands
        Type: sensor_msgs/joy

Output:
    /set/drive_param
        Desc: Desired velocity and angle
        Type: drive_param
```

### Node: keyboard_controller

This node reads keyboard commands and translates them to car commands.

```
Input:
    <physical keyboard presses>

Output:
    /set/drive_param
        Desc: Desired velocity and angle
        Type: drive_param
```