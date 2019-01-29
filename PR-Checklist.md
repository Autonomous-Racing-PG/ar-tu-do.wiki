Before submitting a pull request, check these things:

* Code should compile (that includes the travis build)
* All warnings should be fixed or disabled with a pragma
* Test the code functionality (the code should produce the desired behavior on your machine)
* Apply autoformatting
* Make sure there are no conflicts between your branch and master
* Did you add new dependencies? Add them to the `.travis.yml` and announce them in slack.
* Did you add new ROS topics or nodes? Document them [here](https://github.com/Autonomous-Racing-PG/ros.package/wiki/List-of-important-nodes-and-topics).
* Does your code follow the [style guide](https://github.com/Autonomous-Racing-PG/ros.package/blob/master/CPP_STYLE_GUIDE.md)?