/* 
    NODE GRAPH - this graph contains all nodes and topics of our project. 
    
    How to change the graph:
        Step 1: Edit the file /dev/node_graph/node_graph.dot.m4
        Step 2: Execute the bash script /dev/node_graph/node_graph.sh
            (you may need to install the packages "m4" and "graphviz")
        Step 3: Enjoy the generated .svg file /images/node_graph/node_graph.svg
*/

define(`topics_motor_commands', `"/commands/motor/speed\n/commands/motor/break\n/commands/servo/position"')
define(`topics_racer_commands', `"/racer/left_wheel_back_velocity_controller/command\n/racer/right_wheel_back_velocity_controller/command\n/racer/left_wheel_front_velocity_controller/command\n/racer/right_wheel_front_velocity_controller/command\n/racer/left_steering_hinge_position_controller/command\n/racer/right_steering_hinge_position_controller/command"')
define(`heartbeats', `"/input/heartbeat_manual\n/input/heartbeat_autonomous"')
define(`reinforcement_learning_nodes', `"q_learning\npolicy_gradient"')

digraph {
    newrank = true;
    nodesep = 0.5;
    ranksep = 1;
    rankdir = LR;

    /* ----- VERTICES ----- */

    subgraph cluster_control {
        label = "control";

        car_controller;
        dms_controller;
        drive_parameters_multiplexer;

        "/commands/drive_mode" [shape = box];
        "/commands/drive_param" [shape = box];
        "/commands/emergency_stop" [shape = box];
        topics_motor_commands [shape = box];
    }

    subgraph cluster_physical {
        label = "physical";

        vesc_driver_node [style=dashed];
        vesc_to_odom [style=dashed];
        urg_node [style=dashed];
        imu_node [style=dashed];
    }

    subgraph cluster_manual_control {
        label = "manual";

        joy [style=dashed];
        joystick_controller;
        keyboard_controller;

        "/joy" [shape = box];
        "/input/drive_param/keyboard" [shape = box];
        "/input/drive_param/joystick" [shape = box];
        heartbeats [shape = box];

        {rank=same; joystick_controller; keyboard_controller;}
        {rank=same; "/input/drive_param/keyboard"; "/input/drive_param/joystick";}
    }

    subgraph cluster_simulation {
        label = "simulation";

        vesc_sim_driver;
        lap_timer;
        speedometer;
        crash_detector;
        plot_path;

        topics_racer_commands [shape = box];
        "/crash" [shape = box];
        "/lap_time" [shape = box];

        subgraph cluster_simulation_gazebo {
            label = "gazebo";

            gazebo_simulation [style=dotted];
            gazebo_topics [shape = box];
        }
    }

    subgraph cluster_autonomous {
        label = "autonomous";
        
        wall_following1;
        wall_following2;
        emergency_stop;
        evolutionary;
        reinforcement_learning_nodes;
        cartographer;

        "/reinforcement_learning/episode_result" [shape = box];
        "/input/drive_param/autonomous" [shape = box];
        "/input/emergencystop" [shape = box];

        {rank=same; wall_following1; wall_following2; evolutionary; reinforcement_learning_nodes;}
    }

    subgraph cluster_sensors {
        label = "sensors";

        "/scan" [shape = box];
        "/odom" [shape = box];
        "/imu" [shape = box];

        {rank=same; "/scan"; "/odom"; "/imu";}
    }

    /* ----- EDGES ----- */

    /* node: car_controller */
    "/commands/drive_param" -> car_controller;
    "/commands/drive_mode" -> car_controller;
    "/commands/emergency_stop" -> car_controller;
    car_controller -> topics_motor_commands;

    /* node: dms_controller */
    "/input/emergencystop" -> dms_controller;
    heartbeats -> dms_controller;
    dms_controller -> "/commands/drive_mode";
    dms_controller -> "/commands/emergency_stop";

    /* node: drive_parameters_multiplexer */
    "/commands/drive_mode" -> drive_parameters_multiplexer;
    "/input/drive_param/keyboard" -> drive_parameters_multiplexer;
    "/input/drive_param/joystick" -> drive_parameters_multiplexer;
    "/input/drive_param/autonomous" -> drive_parameters_multiplexer;
    drive_parameters_multiplexer -> "/commands/drive_param";

    /* node: vesc_driver_node */
    topics_motor_commands -> vesc_driver_node;

    /* node: vesc_to_odom */
    vesc_to_odom -> "/odom";

    /* node: urg_node */
    urg_node -> "/scan";

    /* node: imu_node */
    imu_node -> "/imu";

    /* node: joy */
    joy -> "/joy";

    /* node: joystick_controller */
    "/joy" -> joystick_controller;
    joystick_controller -> "/input/drive_param/joystick";
    joystick_controller -> heartbeats;

    /* node: keyboard_controller */
    "/commands/drive_mode" -> keyboard_controller;
    keyboard_controller -> "/input/drive_param/keyboard";
    keyboard_controller -> heartbeats;

    /* node: vesc_sim_driver */
    topics_motor_commands -> vesc_sim_driver;
    vesc_sim_driver -> "/odom";
    vesc_sim_driver -> topics_racer_commands;

    /* node: lap_timer */
    "gazebo_topics" -> lap_timer;
    lap_timer -> "/lap_time";

    /* node: speedometer */
    "gazebo_topics" -> speedometer;

    /* node: crash_detector */
    "gazebo_topics" -> crash_detector;
    crash_detector -> "/crash";

    /* node: plot_path */
    "gazebo_topics" -> plot_path;
    "/crash" -> plot_path;

    /* node: gazebo_simulation */
    topics_racer_commands -> gazebo_simulation;
    gazebo_simulation -> "/scan";
    gazebo_simulation -> "/imu";
    gazebo_simulation -> "gazebo_topics";

    /* node: wall_following1 */
    "/scan" -> wall_following1;
    wall_following1 -> "/input/drive_param/autonomous";

    /* node: wall_following2 */
    "/scan" -> wall_following2;
    wall_following2 -> "/input/drive_param/autonomous";

    /* node: emergency_stop */
    "/scan" -> emergency_stop;
    emergency_stop -> "/input/emergencystop";

    /* node: q_learning & policy_gradient */
    "/scan" -> reinforcement_learning_nodes;
    "/crash" -> reinforcement_learning_nodes;
    "gazebo_topics" -> reinforcement_learning_nodes;
    reinforcement_learning_nodes -> "/input/drive_param/autonomous";
    reinforcement_learning_nodes -> "/reinforcement_learning/episode_result";

    /* node: evolutionary */
    "/scan" -> evolutionary;
    "/crash" -> evolutionary;
    evolutionary -> "/input/drive_param/autonomous";

    /* node: cartographer */
    "/scan" -> cartographer;
    "/imu" -> cartographer [style=dashed];
    "/odom" -> cartographer [style=dashed];
}
