using JuMP
using GLPK
#using Xpress
using Plots

#Question 1
model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  x1 >= 0 )
@variable(model, x2 >= 0 )
# Constraints
@constraint(model, 10x1 +50x2 >= 500)
@constraint(model, 64x1 + 16x2 >= 300)
@constraint(model, x1 + x2 <= 12)
# Objective function:
@objective(model, Min, 1.2x1 + 2.5x2)
optimize!(model)

println("x1 value: ",value(x1))
println("x2 value: ",value(x2))
println("objective value: ",objective_value(model))


#Question 2
model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  x1 >= 0 )
@variable(model, x2 >= 0 )
# Constraints
@constraint(model, 10x1 +50x2 >= 500)
@constraint(model, 64x1 + 16x2 >= 300)
@constraint(model, x1 + x2 <= 10)
# Objective function:
@objective(model, Min, 1.2x1 + 2.5x2)
optimize!(model)

println("x1 value: ",value(x1))
println("x2 value: ",value(x2))
println("objective value: ",objective_value(model))


#Question 3
model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  x1 >= 0 )
@variable(model, x2 >= 0 )
# Constraints
@constraint(model, 20x1 + 10x2 <= 300)
@constraint(model, x1 + x2 >= 20)
# Objective function:
@objective(model, Max, 5x1 + 2x2)
optimize!(model)

println("x1 value: ",value(x1))
println("x2 value: ",value(x2))
println("objective value: ",objective_value(model))


#Question 4
model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  x1 >= 0 )
@variable(model, x2 >= 0 )
# Constraints
@constraint(model, 25x1 + 5x2 >= 30)
@constraint(model, .5x1 + 4x2 >= 8)
@constraint(model, 3x1 + x2 <= 10)
# Objective function:
@objective(model, Min, 0.4x1 + .1x2)
optimize!(model)

println("x1 value: ",value(x1))
println("x2 value: ",value(x2))
println("objective value: ",objective_value(model))



#Question 5
model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  x1 >= 0 )
@variable(model, x2 >= 0 )
# Constraints
@constraint(model, 40x1 + 400x2 >= 50000)
@constraint(model, x1 >= 2000/40)
@constraint(model, .99x1 - .7x1 + .65x2 - .7x2 >= .7)
@constraint(model, 25x1 + 10x2 <= 6000)
# Objective function:
@objective(model, Min, x1 + x2)
optimize!(model)

println("x1 value: ",value(x1))
println("x2 value: ",value(x2))
println("objective value: ",objective_value(model))


#Question 6
model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# x1 is a
# x2 is b

price = [300, 320, 280, 395, 495, 510, 580, 610, 700, 525]
size_h = [200, 280, 120, 205, 595, 685, 625, 800, 975, 895]
num_houses = size(size_h, 1)

@variable(model,  x1 >= 0 )
@variable(model, x2 >= 0 )
@variable(model, er[1:num_houses] >= 0)
# Constraints
for i in 1:num_houses
    @constraint(model, er[i] >= price[i] - (x1 * size_h[i] + x2))
    @constraint(model, er[i] >= -(price[i] - (x1 * size_h[i] + x2)))
end
# Objective function:
@objective(model, Min, sum(er[i] for i in 1:num_houses))
optimize!(model)

println("x1 value: ",value(x1))
println("x2 value: ",value(x2))
println("objective value: ",objective_value(model))
