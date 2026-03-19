import std.stdio;
import std.math;
import std.conv;
import std.exception;

// gravitational constant
enum G = -9.8067;

struct Result
{
    // initial velocity components
    double xVelocity;
    double yVelocity;

    // time to target
    double time;

    // initial velocity calculations
    double velocity() => sqrt(xVelocity * xVelocity + yVelocity * yVelocity);
    double angle() => atan(yVelocity / xVelocity); // elevation angle (in radians) of the shooter.
}

struct Calculation
{
    double xDistance; // distance to the target
    double yDistance; // difference in elevation to the target

    Result calculate(double theta) {
        auto tanTheta = tan(theta);
        auto term = -2 * (yDistance - xDistance * tanTheta) / G;
        auto t = sqrt(term); // time
        auto vx = xDistance / t; // initial x velocity
        auto vy = (xDistance * tanTheta) / t - G * t;
        return Result(xVelocity: vx, yVelocity: vy, time: t);
    }

    // validate the result is correct
    void validate(double theta, Result result) {
        // y = y0 + Vy*t + 1/2 G t^2
        auto finalY = 0 + result.yVelocity * result.time + 0.5 * G * result.time * result.time;
        // x = x0 + Vx*t
        auto finalX = 0 + result.xVelocity * result.time;
        // Vy = Vy0 + G * t
        // Vx = Vx0
        auto finalYVelocity = result.yVelocity + G * result.time;
        auto finalTheta = atan(finalYVelocity / result.xVelocity);
        // checks
        enforce(abs(finalY - yDistance) < 0.00001, i"Y distance calculation incorrect, expected $(yDistance), calculated $(finalY)".text);
        enforce(abs(finalX - xDistance) < 0.00001, i"X distance calculation incorrect, expected $(xDistance), calculated $(finalX)".text);
        enforce(abs(finalTheta - theta) < 0.00001, i"Final theta calculation incorrect, expected $(theta), calculated $(finalTheta)".text);
    }
}

int main(string[] args)
{
    if(args.length != 4) {
        stderr.writeln(i"Usage: $(args[0]) x y theta");
        return 1;
    }
    auto calc = Calculation(xDistance: args[1].to!double, yDistance: args[2].to!double);
    auto theta = args[3].to!double;
    auto thetarad = theta * PI / 180;
    auto result = calc.calculate(thetarad);
    calc.validate(thetarad, result);
    writeln(i"Result: speed = $(result.velocity), angle = $(result.angle * 180 / PI), time to target = $(result.time)");
    return 0;
}
