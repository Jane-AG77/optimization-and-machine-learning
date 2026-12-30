#=
Gradient Based Optimization and Descent Methods

Acadmic project completed during Optimization at UCD, Spring 2026

Explores effects of utilizing different descent methods, including Gradient Descent, Momentum, NesterovMomentum, Adagrad, and Adam

Key concepts: Binary decision variables, integer programming, constraint satisfaction, mathematical modeling, JuMP, GLPK
=#

#necessary functions from lab solution given by the Professor
using LinearAlgebra
using Plots 
using Vec
function run_descent_method(descent_method, initial_point, steps, f, df)
    
    current_point = initial_point
    pointsX = [initial_point[1]]
    pointsY = [initial_point[2]]
    
    for i in 1 : steps
        current_step = step!(descent_method, df, current_point)
        push!(pointsX, current_step[1])
        push!(pointsY, current_step[2])
        current_point = current_step
    end
    return pointsX, pointsY
end

abstract type DescentMethod end

struct GradientDescent <: DescentMethod
    learning_rate 
end

mutable struct Momentum <: DescentMethod
    learning_rate # learning rate
    momentum_decay # momentum decay
    momentum # momentum
end

mutable struct NesterovMomentum <: DescentMethod
    learning_rate # learning rate
    momentum_decay # momentum decay
    momentum # momentum
end

mutable struct Adagrad <: DescentMethod
    learning_rate
    epsilon
    sum_gradients

    function Adagrad(learning_rate::Float64, epsilon::Float64, dim::Vector{Float64})
        sum_gradients = dim 
        new(learning_rate, epsilon, sum_gradients)
    end
end

mutable struct Adam <: DescentMethod
    learning_rate # learning rate
    decay_v # decay_v
    decay_s # decay_s
    epsilon # small value
    counter # step counter
    v # 1st moment estimate
    s # 2nd moment estimate
end

function step!(self::GradientDescent, df, current_point,clip=0.01)
    gradient = df(current_point[1],current_point[2])
    magnitude = norm(gradient)
    #If the gradient vector magnitude is very small, do not normalise the gradient
    if magnitude > clip
        gradient = gradient / magnitude
    end
    return current_point .- (gradient * self.learning_rate)
end

function step!(self::Momentum, df, current_point, clip=0.01)
    
    learning_rate, momentum_decay = self.learning_rate, self.momentum_decay
    momentum, gradient= self.momentum, df(current_point[1],current_point[2])
    magnitude = norm(gradient)
    if magnitude > clip
        gradient = gradient / magnitude
    end
    self.momentum = momentum_decay*momentum .- learning_rate*gradient
    return current_point .+ self.momentum
end

function step!(self::NesterovMomentum, df, current_point, clip=0.01)
    
    learning_rate, momentum_decay = self.learning_rate, self.momentum_decay
    momentum = self.momentum
    nesterov = current_point .+ momentum_decay*momentum
    gradient = df(nesterov[1],nesterov[2])
    magnitude = norm(gradient)
    if magnitude > clip
        gradient = gradient ./ magnitude
    end
    self.momentum = momentum_decay*momentum .- learning_rate*gradient
    return current_point .+ self.momentum 
end

function step!(self::Adagrad, df, current_point, clip=0.01)
    learning_rate, epsilon = self.learning_rate, self.epsilon
    sum_gradients, gradient = self.sum_gradients, df(current_point[1],current_point[2])
    magnitude = norm(gradient)
    if magnitude > clip
        gradient = gradient / magnitude
    end
    sum_gradients[:] += gradient .^ 2
    return current_point - learning_rate*gradient ./ (sqrt.(sum_gradients) .+ epsilon)
end

function step!(self::Adam, df, current_point, clip=0.01)
    
    learning_rate, decay_v = self.learning_rate, self.decay_v
    decay_s, epsilon, = self.decay_s, self.epsilon
    counter = self.counter
    s, v = self.s, self.v
    
    gradient = df(current_point[1],current_point[2])
    magnitude = norm(gradient)
    if magnitude > clip
        gradient = gradient / magnitude
    end
    
    v[:] = decay_v*v .+ (1-decay_v)*gradient
    s[:] = decay_s*s .+ (1-decay_s)*gradient.*gradient
    
    self.counter = counter += 1
    v_hat = v ./ (1 - decay_v^counter)
    s_hat = s ./ (1 - decay_s^counter)
    
    return current_point .- learning_rate*v_hat ./ (sqrt.(s_hat) .+ epsilon)
end

#my code!
#first set of functions
f(x,y) = (1-x)^2 + (20 * (y - x^2)^2)
df(x,y) = [2x - 2 - 80x*y + 80x^3, 40y - 40x^2]

#determining domain
xDomain = range(-4, 4, length=100)
yDomain = range(-4, 4, length=100)
zFill = @. f(xDomain', yDomain)

#selecting descent methods
descent_methods = Tuple{DescentMethod, String, String, Int, VecE2{Float64}}[]
push!(descent_methods, (Momentum(0.1,0.9,zeros(2)), "Momentum", "blue", 100, (-2, 2)))
push!(descent_methods, (NesterovMomentum(0.1,0.9,zeros(2)), "NesterovMomentum", "green", 100, (-2, 2)))
push!(descent_methods, (Adam(0.1, 0.9, 0.9, 1e-8, 0, zeros(2), zeros(2)), "Adam", "purple", 100,(-2, 2)))
push!(descent_methods, (GradientDescent(0.1), "GradientDescent", "red", 100, (-2, 2)))

plots = contour(xDomain, yDomain, zFill,cbar=false,color=:turbo,lw=1)

#running various descent methods 
for (descent_method, name, color, number_of_steps,initial_point) in descent_methods
    pointsX, pointsY = run_descent_method(descent_method, initial_point, number_of_steps, f, df)
    plot!(pointsX, pointsY, seriestype=:line, linecolor=color, label=name, linewidth=2)
    println(name)
    lastX = pointsX[end]
    lastY = pointsY[end]
    println("(", lastX, ", ", lastY, ")")
    println("Euclidean Distance from optimal point: ", sqrt((1 - lastX)^2 + (1 - lastY)^2))
end 

#plotting
plot(plots)

#second set of functions
f(x,y) = (1-x)^2 + (y-x^2)^2
df(x,y) = [(2*(x-1)) - (4x*(y-x^2)), (2*(y-x^2))]

#determining domain
xDomain = range(-4, 4, length=100)
yDomain = range(-4, 4, length=100)
zFill = @. f(xDomain', yDomain)

#selecting descent methods
descent_methods = Tuple{DescentMethod, String, String, Int, VecE2{Float64}}[]
push!(descent_methods, (Momentum(0.1,0.9,zeros(2)), "Momentum", "blue", 100, (-2, 2)))
push!(descent_methods, (NesterovMomentum(0.1,0.9,zeros(2)), "NesterovMomentum", "green", 100, (-2, 2)))
push!(descent_methods, (Adam(0.1, 0.9, 0.9, 1e-8, 0, zeros(2), zeros(2)), "Adam", "purple", 100,(-2, 2)))
push!(descent_methods, (GradientDescent(0.1), "GradientDescent", "red", 100, (-2, 2)))

plots = contour(xDomain, yDomain, zFill,cbar=false,color=:turbo,lw=1)

#running various descent methods
for (descent_method, name, color, number_of_steps,initial_point) in descent_methods
    pointsX, pointsY = run_descent_method(descent_method, initial_point, number_of_steps, f, df)
    plot!(pointsX, pointsY, seriestype=:line, linecolor=color, label=name, linewidth=2)
end 

#plotting
plot(plots)
