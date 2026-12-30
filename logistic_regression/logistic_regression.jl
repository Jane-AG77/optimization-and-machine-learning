#=
Logistic Regression and startup prediction

Acadmic project completed during Optimization at UCD, Spring 2026

Kep concepts: Gradient descent, optimization, predictions
=#

using LinearAlgebra

#code from Professor for creating GradientDescent and step methods
abstract type DescentMethod end

struct GradientDescent <: DescentMethod
    learning_rate 
end

function step!(self::GradientDescent, df, current_point,clip=0.01)
    gradient = df(current_point[1],current_point[2],current_point[3])
    magnitude = norm(gradient)
    #If the gradient vector magnitude is very small, do not normalise the gradient
    if magnitude > clip
        gradient = gradient / magnitude
    end
    return current_point .- (gradient * self.learning_rate)
end

function run_descent_method(descent_method, initial_point, steps, f, df)
    
    current_point = initial_point
    pointsX = [initial_point[1]]
    pointsY = [initial_point[2]]
    pointsZ = [initial_point[3]]
    
    for i in 1 : steps
        current_step = step!(descent_method, df, current_point)
        push!(pointsX, current_step[1])
        push!(pointsY, current_step[2])
        push!(pointsZ, current_step[3])
        current_point = current_step
    end
    return pointsX, pointsY, pointsZ
end

function y_hat(startup, dataset, w1, w2, b)
    z = w1 * dataset[startup, 1] + w2 * dataset[startup, 2] + b
    y = 1 / (1 + exp(-z))
    return y
end

dataset = [1 1 0; 2 1 0; 1.5 2 0; 4 4 1; 5 3 1; 3.5 5 1; 2.5 3.0 1; 2.11 2.5 0]

f(w1, w2, b) = - (1/8) * sum(i -> dataset[i, 3] * log(y_hat(i, dataset, w1, w2, b) + 1e-8) + (1 - dataset[i, 3]) * log(1 - y_hat(i, dataset, w1, w2, b) + 1e-8), 1:8)
df(w1, w2, b) = [(-(1/8) * sum(i -> (dataset[i, 3] - y_hat(i, dataset, w1, w2, b)) * dataset[i, 1], 1:8)), (-(1/8) * sum(i -> (dataset[i, 3] - y_hat(i, dataset, w1, w2, b)) * dataset[i,2], 1:8)), (-(1/8) * sum(i -> (dataset[i, 3] - y_hat(i, dataset, w1, w2, b)), 1:8))]

pointsX, pointsY, pointsZ = run_descent_method(GradientDescent(0.1), (0.0, 0.0, 0.0), 1000, f, df)

lastX = pointsX[1001]
lastY = pointsY[1001]
lastZ = pointsZ[1001]

z = lastX * 3 + lastY * 2.5 + lastZ
prediction = 1/ (1 + exp(-z))

if(prediction > 0.5)
    println("Startup is predicted to be funded!")
else
    println("Startup is predicted not to be funded.")
end
