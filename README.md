<div align="center">

# Quadcopter Path Planning & Control

**An autonomous quadcopter in simulation: RRT\* plans a route around obstacles, and a reworked flight controller flies it.**

<img src="https://img.shields.io/badge/MATLAB-0076A8?style=flat" /> <img src="https://img.shields.io/badge/Simulink-E8590C?style=flat" /> <img src="https://img.shields.io/badge/RRT*-7C3AED?style=flat" /> <img src="https://img.shields.io/badge/PID_Control-2563EB?style=flat" /> <img src="https://img.shields.io/badge/Robotics-059669?style=flat" />

*MECH7010 Contemporary Robotics, individual project (2023) · MSc Innovative Design & Technology · The University of Hong Kong · by **Lau Ling Kei***

<img src="figures/flight_sim.gif" alt="Quadcopter flying in simulation" width="560" />

</div>

---

## The brief

Make a quadcopter fly without a pilot, using MATLAB's quadcopter simulation:

1. Get the simulation platform running.
2. **Tune and test the flight controller.**
3. **Implement the key parts of RRT\***, a path-planning algorithm, so the drone can find its own route around obstacles.

The course provided the drone model, sensors, state estimator and base controller. The parts I built are filled in on the diagram below.

<img src="figures/control_architecture.png" alt="Control architecture" />

## 1 · Evaluating the default controller

First I measured the template controller's step response in X and Y, to see what needed fixing.

| | Overshoot | Rise time | Settling time | Steady-state error |
|---|---|---|---|---|
| **X** | 53 % | 0.70 s | 11.5 s | ≈ 0.006 m |
| **Y** | 108 % | 0.93 s | 24.3 s | ≈ 0.04 m |

<img src="figures/original/default_controller_xyz.png" width="480" />

**Verdict:** it rises quickly, but it overshoots badly and takes a long time to settle. It would cope poorly with disturbances such as wind.

## 2 · Reworking the flight controller

I replaced the simple velocity damping in the XY loop with a dedicated **velocity controller**: a PID subsystem with a discrete derivative and anti-windup. I also raised the XY position gain from 0.24 to 0.82.

<img src="figures/original/reworked_controller_simulink.png" />
<sub>Flight Controller in Simulink: the highlighted block is my velocity controller, which sits between the position loop and the attitude loop.</sub>

| | P | I | D | Anti-windup |
|---|---|---|---|---|
| **Velocity PID (final)** | 0.000623 | 0.000942 | 0.00817 | 0.0008 |

<img src="figures/original/reworked_controller_results.png" />
<sub>30 s test: position (right) and velocity (left), estimate vs reference.</sub>

**Honest result:**
- Overshoot in X and Y is gone, and Z holds altitude well.
- The response is now **sluggish**: X lags the step changes by several seconds.
- On a longer 180 s run following the trajectory, the **X axis oscillated with growing amplitude**, so the tuning isn't finished. With more time I'd tune the loops one at a time (inner velocity loop first, then position) and test them against disturbances.

<img src="figures/original/reworked_controller_results_2.png" />
<sub>180 s run: Y and Z stay stable; X oscillation grows.</sub>

## 3 · RRT\* path planning

RRT\* grows a random tree of collision-free paths from start to goal, and keeps re-linking nodes so that the route gets shorter as the tree grows. I implemented two of its core steps in [`matlab/rrt_star/`](matlab/rrt_star):

- **`steer.m`:** takes a step of at most ε from the nearest tree node towards the random sample. If the sample is closer than ε, it goes straight there.
- **Choose-parent (in `RRTStar.m`):** among all nodes within radius *r* = 15 of the new node, connect it to whichever gives the **lowest total path cost** without crossing an obstacle.

<table>
<tr>
<td width="50%"><img src="figures/original/rrt_star_tree.png" /><br/><sub>The tree (black) and rewired candidate edges (green) around obstacles; the final path is in red.</sub></td>
<td width="50%"><img src="figures/original/minimum_snap_trajectory.png" /><br/><sub>The waypoints smoothed into a minimum-snap trajectory (from the course code), which the drone then flies.</sub></td>
</tr>
</table>

## Files

```
matlab/rrt_star/RRTStar.m   RRT* main loop: my choose-parent step is marked "Step 2" and "Step 3"
matlab/rrt_star/steer.m     my steer function
matlab/result_analysis.m    my script for plotting estimate vs reference (position and velocity)
simulink/flightController.slx   final flight controller, with my velocity PID subsystem
figures/                    GIF, architecture diagram, original result screenshots
```

**To run:** this repo contains only my files. They drop into the MathWorks `asbQuadcopter` quadcopter project that the course provided, replacing the files of the same name. It needs MATLAB R2020b+ with Aerospace Blockset, Simulink 3D Animation and Simulink Control Design. The other RRT\* helpers (`dist.m`, `noCollision.m`, the map files) and the minimum-snap code come from that course package and aren't redistributed here.

## License

© 2023 Lau Ling Kei. All rights reserved. Shared for portfolio viewing only; see [LICENSE](LICENSE).
