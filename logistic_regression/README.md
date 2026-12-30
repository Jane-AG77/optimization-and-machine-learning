***OUTPUT***
Startup is predicted to be funded!

Question 3: 
I had to update the step and run_descent_method functions from the lab to accomodate three variables. They are below. 
I added a third current point for the step function. I created a pointsZ variable and added a push! statement to include that variable in the run_descent_method function.

I created a y_hat function that I could use in the BCE function and its derivative to make the summation easier.
    This function takes in an array version of the table provided where the first column is x1, the second column is x2, and the third column is y.
    It also takes in a variable called startup, which indicates the row of the table to look at. 
    Finally, this function takes in values of w1, w2, and b, which are the variables for the equation.

For the actual function and its derivative, I substituted in 8 for m, and considered y, x1, and x2 as constants.
To get the derivative of this equation I used the following math:
Derivative of larger equation (with respect to y_hat), derivative with chain rule of z, and then derivative with chain rule of w1/w2/z
    dL/dy_hat = y/y_hat - (1 - y)/(1 - y_hat)
    dy_hat/dz = e^-z/(1+e^-z)^2, which is equal to y_hat(1-y)
    Multiply dL/dy_hat and y_hat(1 - y) to get y-y_hat
    dz/dw1 = x1, dz/dw2 = x2, dz/db = 1
    So, dL/dwl = (y-y_hat)(x1), dL/dw2 = (y-y_hat)(x2), dL/db = (y-y_hat)
    It needs to be in terms of the variables w1, w2, and b, so y_hat = 1/(1+e^(-(w1x1 + w2x2 + b)))
