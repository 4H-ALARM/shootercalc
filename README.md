# 2026 shooting calculator

This calculator is a proof-of-design for the physics calculation determining the correct speed and hood angle to shoot for a robot trying to land fuel in the hub or to any distance/elevation at a desired target angle.

1. This does not take into account any Magnus/drag effects.
2. This does not implement shoot-on-the-move (yet).
3. Some heavy calculations here, it's probably best to only calculate this infrequently. Maybe use a lookup table.

## Math

The math involved is a solution of 4 separate equations with 4 variables. The result is a plug-in formula for calculating the time, from which the X velocity and Y velocity can be derived using the standard motion equations.

The variables are x velocity, initial y velocity, final y velocity, and time.

Constant factors for the algebra are X distance, Y distance, desired entry angle Theta.

TODO: show all the math.
