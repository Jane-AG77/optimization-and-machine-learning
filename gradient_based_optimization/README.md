a) first equation
The partial derivatives of this equation are:
Partial derivative with respect to x: 2(1-x)(-1) + 40(y-x^2)(-2x)
                                      2(x - 1) - 80(x)(y- x^2)
Partial derivative with respect to y: 40(y-x^2)

Optimal solution is when derivatives are 0:
First simplify: 
Partial derivative with respect to y = 40y - 40x^2
    y = x^2
    y - x^2 = 0
Partial derivative with respect to x = 2x - 2 - 80xy + 80x^3
0 = 2x - 2 - 80x (y - x^2)
2(x-1) = 0
x = 1
y = 1
Optimal solution is (1, 1)

Success of techniques: 
Based on Euclidean distance, the most successful technique was Adam. It was very close to the optimal solution (1.0497176632477927, 1.1470332858611667)
Next closest was Nesterov Momentum, followed by Momentum, and furthest was Gradient Descent. 
I do observe a benefit of Adam over the other techniques. It was the best technique and got the closest to the optimal solution.
Nesterov momentum also got fairly close (0.8173692103844142, 0.827688651446797), however there was a .1 increase in Euclidean distance from the optimal solution between Adam and 
    Nesterov momentum.
Over momentum and especially gradient descent Adam was noticeably more successful.
The issue with gradient descent was that it oscillated, and progressed very slowly. You can so the line going back and forth as gradient descent struggled to move in the correct direction along the x axis 
    because of the curvature of the valley. Gradient descent falls into a zig-zag back and forth with little actual progression.
Normal momentum struggled to follow the function precisely. It originally started to move in the correct direction along the valley. However, the adjustment of momentum did not occur quickly enough as the gradient changed.
    This technique produced values slightly off from the true optimal solution.
Nesterov momentum struggled to stop at the right point. It continued on a little bit past the true optimal point (overshoot).
Adam had the best score because it still uses momentum to prevent getting stuck, but it adjusts learning rate to prevent the issues of going past the point or struggling to adjust to new trends (adaptive learning rate).

b) second equation
The Rosenbrock function is not convex, and is hard to find the minimum for because it has a narrow and curved valley. 
This version of the function is easier than the one from the last part because the second term has a smaller coefficient, reducing curvature in the y-direction.
In the first equation, when the value of y was off, it would cause major adjustment and zig-zagging on the part of gradient descent.
This is because gradient descent doesn't have any sense of where it has been before (it only uses the current gradient). This means it went back and forth a lot and was not successful.
Because the second term isn't weighted as much, it was able to find a much better solution and had better accuracy this time.
Adam has components of momentum, which allow it to remember past graidents. This prevents zig-zagging like what happens in gradient descent.
Adam also has an adaptive learning rate, which makes it smarter and more targeted about step size. 

First set of equations: 
Momentum
(0.7920690441390874, 0.4961784461202407)
Euclidean Distance from optimal point: 0.5450426043522175
NesterovMomentum
(0.8173692103844142, 0.827688651446797)
Euclidean Distance from optimal point: 0.2510880446294402
Adam
(1.0497176632477927, 1.1470332858611667)
Euclidean Distance from optimal point: 0.15521157556687737
GradientDescent
(-1.0180894176967432, 0.9713258771702432)
Euclidean Distance from optimal point: 2.01829311625929
