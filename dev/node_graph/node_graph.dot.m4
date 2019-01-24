/* 
    NODE GRAPH - this graph contains all nodes and topics of our project. 
    
    How to change the graph:
        Step 1: Edit the file /dev/node_graph/node_graph.dot.m4
        Step 2: Execute the bash script /dev/node_graph/node_graph.sh
        Step 3: Enjoy the generated .svg file /images/node_graph/node_graph.svg
*/

define(`topics_motor_commands', `"/commands/motor/speed\n/commands/motor/break\n/commands/servo/position"')
define(`topics_racer_commands', `"/racer/left_wheel_back_velocity_controller/command\n/racer/right_wheel_back_velocity_controller/command\n/racer/left_wheel_front_velocity_controller/command\n/racer/right_wheel_front_velocity_controller/command\n/racer/left_steering_hinge_position_controller/command\n/racer/right_steering_hinge_position_controller/command"')

digraph {
    newrank = true;
    /*rankdir = LR;*/

    /* ----- VERTICES ----- */

    subgraph cluster_control {
        label = "control";

        car_controller;
        dms_controller;
        drive_parameters_multiplexer;

        "/input/drive_param/keyboard" [shape = box];
        "/input/drive_param/joystick" [shape = box];
        "/input/drive_param/wallfollowing" [shape = box];
        "/set/drive_param" [shape = box];
        "/command" [shape = box];
        "/set/dms" [shape = box];
        topics_motor_commands [shape = box];

        {rank=same; "/input/drive_param/keyboard"; "/input/drive_param/joystick"; "/input/drive_param/wallfollowing";}
    }

    subgraph cluster_physical {
        label = "physical";

        vesc_driver_node [style=dashed];
    }

    subgraph cluster_manual_control {
        label = "manual";

        joy [style=dashed];
        joystick_controller;
        keyboard_controller;

        "/joy" [shape = box];

        {rank=same; joystick_controller; keyboard_controller;}
    }

    subgraph cluster_simulation {
        label = "simulation";

        vesc_sim_driver;

        topics_racer_commands [shape = box];

        subgraph cluster_simulation_gazebo {
            label = "gazebo";

            gazebo_simulation [style=dotted];
        }
    }

    subgraph cluster_autonomous {
        label = "autonomous";
        
        wall_following;
        autonomous_control;

        "/pid_input" [shape = box];
    }

    subgraph cluster_sensors {
        label = "sensors";

        "/racer/laser/scan" [shape = box];
        "/odom" [shape = box];

        {rank=same; "/racer/laser/scan"; "/odom";}
    }

    /* ----- EDGES ----- */

    /* node: joy */
    joy -> "/joy";

    /* node: joystick_controller */
    "/joy" -> joystick_controller;
    joystick_controller -> "/input/drive_param/joystick";
    joystick_controller -> "/set/dms";

    /* node: keyboard_controller */
    keyboard_controller -> "/input/drive_param/keyboard";
    keyboard_controller -> "/set/dms";

    /* node: gazebo_simulation */
    topics_racer_commands -> gazebo_simulation;
    gazebo_simulation -> "/racer/laser/scan";

    /* node: wall_following */
    "/racer/laser/scan" -> wall_following;
    wall_following -> "/pid_input";

    /* node: autonomous_control*/
    "/pid_input" -> autonomous_control;
    autonomous_control -> "/input/drive_param/wallfollowing";

    /* node: drive_parameters_multiplexer */
    "/input/drive_param/keyboard" -> drive_parameters_multiplexer;
    "/input/drive_param/joystick" -> drive_parameters_multiplexer;
    "/input/drive_param/wallfollowing" -> drive_parameters_multiplexer;
    drive_parameters_multiplexer -> "/set/drive_param";
    
    /* node: vesc_sim_driver */
    topics_motor_commands -> vesc_sim_driver;
    vesc_sim_driver -> "/odom";
    vesc_sim_driver -> topics_racer_commands;

    /* node: vesc_driver_node */
    topics_motor_commands -> vesc_driver_node;

    /* node: car_controller */
    "/command" -> car_controller;
    "/set/drive_param" -> car_controller;
    car_controller -> topics_motor_commands;

    /* node: dms_controller */
    "/set/dms" -> dms_controller;
    dms_controller -> "/command";
}