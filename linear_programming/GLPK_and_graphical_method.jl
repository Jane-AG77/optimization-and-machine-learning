using JuMP
using GLPK
#using Xpress
using Plots


#Question 1
model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  y1 >= 0 )
@variable(model, y2 >= 0 )
@variable(model, y3 >= 0 )
# Constraints
@constraint(model, 4y1 + y2 + 5y3 >= 7)
@constraint(model, 3y1 + -2y2 + 2y3 >= 1)
# Objective function:
@objective(model, Min, 3y1 + 4y2 + 3y3)
optimize!(model)

println("The problem has $(termination_status(model)) solution")

println("y1 value: ",value(y1))
println("y2 value: ",value(y2))
println("y3 value: ",value(y3))
println("objective value: ",objective_value(model))

model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  x1 >= 0 )
@variable(model, x2 >= 0 )
# Constraints
@constraint(model, 4x1 + 3x2 <= 3)
@constraint(model, x1 - 2x2 <= 4)
@constraint(model, 5x1 + 2x2 <= 3)
# Objective function:
@objective(model, Max, 7x1 + x2)
optimize!(model)

println("The problem has $(termination_status(model)) solution")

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
@constraint(model, 4x1 + 3x2 <= 3)
@constraint(model, x1 - 2x2 == 4)
@constraint(model, 5x1 + 2x2 <= 3)
# Objective function:
@objective(model, Max, 7x1 + x2)
optimize!(model)

println("The problem has $(termination_status(model)) solution")

println("x1 value: ",value(x1))
println("x2 value: ",value(x2))
println("objective value: ",objective_value(model))

model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  y1 >= 0 )
@variable(model, y2)
@variable(model, y3 >= 0 )
# Constraints
@constraint(model, 4y1 + y2 + 5y3 >= 7)
@constraint(model, 3y1 + -2y2 + 2y3 >= 1)
# Objective function:
@objective(model, Min, 3y1 + 4y2 + 3y3)
optimize!(model)

status = termination_status(model)

# Simple interpretation
if status == MOI.OPTIMAL
    println("Feasible")
    println("Objective = ", objective_value(model))
elseif status == MOI.INFEASIBLE
    println("Infeasible")
elseif status == MOI.DUAL_INFEASIBLE
    println("Unbounded")
else
    println("Other status: ", status)
end

println("y1 value: ",value(y1))
println("y2 value: ",value(y2))
println("y3 value: ",value(y3))
println("objective value: ",objective_value(model))


#Question 3
model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  x1 >= 0 )
@variable(model, x2 >= 0 )
# Constraints
@constraint(model, 4x1 - 3x2 <=3)
@constraint(model, x1 - 2x2 <=4)
@constraint(model, 5x1 - 2x2 <=3)
# Objective function:
@objective(model, Max, 7x1 + x2)
optimize!(model)

status = termination_status(model)

if status == MOI.OPTIMAL
    println("Feasible")
    println("Objective = ", objective_value(model))
elseif status == MOI.INFEASIBLE
    println("Infeasible")
elseif status == MOI.DUAL_INFEASIBLE
    println("Unbounded")
else
    println("Other status: ", status)
end

println("x1 value: ",value(x1))
println("x2 value: ",value(x2))
println("objective value: ",objective_value(model))


model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  y1 >= 0 )
@variable(model, y2 >= 0 )
@variable(model, y3 >= 0 )
# Constraints
@constraint(model, 4y1 + y2 + 5y3 >= 7)
@constraint(model,-3y1 -2y2 -2y3 >= 1)
# Objective function:
@objective(model, Min, 3y1 + 4y2 + 3y3)
optimize!(model)

status = termination_status(model)

if status == MOI.OPTIMAL
    println("Feasible")
    println("Objective = ", objective_value(model))
elseif status == MOI.INFEASIBLE
    println("Infeasible")
elseif status == MOI.DUAL_INFEASIBLE
    println("Unbounded")
else
    println("Other status: ", status)
end

println("y1 value: ",value(y1))
println("y2 value: ",value(y2))
println("objective value: ",objective_value(model))


#Question 4 

# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  y1 >= 0 )
@variable(model, y2 >= 0 )
@variable(model, y3 >= 0 )
# Constraints
@constraint(model, y1 - y3 >= 3)
@constraint(model, 2y1 - 4y2 + 3y3 >= 1)
@constraint(model, -1y1 + 3y2 -2y3 >= -3)
# Objective function:
@objective(model, Min, 4y1 + 2y2 + 5y3)
optimize!(model)

status = termination_status(model)

if status == MOI.OPTIMAL
    println("Feasible")
    println("Objective = ", objective_value(model))
elseif status == MOI.INFEASIBLE
    println("Infeasible")
elseif status == MOI.DUAL_INFEASIBLE
    println("Unbounded")
else
    println("Other status: ", status)
end

println("y1 value: ",value(y1))
println("y2 value: ",value(y2))
println("y3 value: ",value(y3))
println("objective value: ",objective_value(model))

model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  x1 >= 0 )
@variable(model, x2 >= 0 )
@variable(model, x3 >= 0 )
# Constraints
@constraint(model, 2x1 - x2 + x3 <=4)
@constraint(model, -4x1 +3x2 <=2)
@constraint(model, 3x1 -2x2 -x3 <=5)
# Objective function:
@objective(model, Max, x1 - 3x2 + 3x3)
optimize!(model)

status = termination_status(model)

if status == MOI.OPTIMAL
    println("Feasible")
    println("Objective = ", objective_value(model))
elseif status == MOI.INFEASIBLE
    println("Infeasible")
elseif status == MOI.DUAL_INFEASIBLE
    println("Unbounded")
else
    println("Other status: ", status)
end

println("x1 value: ",value(x1))
println("x2 value: ",value(x2))
println("x3 value: ",value(x3))
println("objective value: ",objective_value(model))

#Question 5
#Graphical Method

using Plots
x1 = [0,4]; y1 = [4,0]
x2 = [0,3]; y2 = [6,0]

# Plotting constraint lines
p1 = plot(x1, y1,lw=3, annotation=[(3,2,"x1 + x2 <=4",6)])
p2=plot!(p1, x2, y2,lw=3,annotation=[(1,5,"2x1 + x2 <= 6",6)])

# Plotting points on the feasible region
p3=plot!(p2, [0,0, 2,3], [0,4,2,0], seriestype = :scatter,legend = false,color="red")


# Plotting objective function with different values
# We keep increasing or decreasing the objective value till we find the optimal solution
obj_val = 14
x3 = [0,obj_val/40]; y3 = [obj_val/30,0]
p4=plot!(p3, x3, y3,lw=3,annotation=[(2,3,"40H + 30W = $(obj_val)",6)])

# In practice, it is enough to figure out the two constraints whose intersection will yield the optimal solution
# Then, compute the optimal point yourself
# We now show the optimal point
p5=plot!(p4,[0,3.5],[4.66666667,0],lw=2,arrow=0.4,annotation=[(20,20,"Optimal Point(H=132,W=36)",8)])

# Plotting feasible region
x=[0,0, 2,3]; y=[0,4,2,0]
plot!(p4,x,y,palette = cgrad(:grays),lw=4, fill = 0, α = 0.4,annotation=[(60,35,"Feasible Region",8)])

using Plots
x1 = [0,4]; y1 = [2,0]
x2 = [0,3]; y2 = [3,0]

# Plotting constraint lines
p1 = plot(x1, y1,lw=3, annotation=[(3,2,"x + 2y >= 4",6)])
p2=plot!(p1, x2, y2,lw=3,annotation=[(1,5,"x + y >= 3",6)])

# Plotting points on the feasible region
p3=plot!(p2, [0,0,5, 5, 4, 2], [3, 5, 5, -.5, 0, 1], seriestype = :scatter,legend = false,color="red")


# Plotting objective function with different values
# We keep increasing or decreasing the objective value till we find the optimal solution
obj_val = 14
x3 = [0,obj_val/40]; y3 = [obj_val/30,0]
p4=plot!(p3, x3, y3,lw=3,annotation=[(2,3,"40H + 30W = $(obj_val)",6)])

# In practice, it is enough to figure out the two constraints whose intersection will yield the optimal solution
# Then, compute the optimal point yourself
# We now show the optimal point
p5=plot!(p4,[0,3.5],[2.333333,0],lw=2,arrow=0.4,annotation=[(20,20,"Optimal Point(H=132,W=36)",8)])

# Plotting feasible region
x=[0,0,5, 5, 4, 2, 0]; y=[3, 5, 5, -.5, 0, 1, 3]
plot!(p4,x,y,palette = cgrad(:grays),lw=4, fill = 0, α = 0.4,annotation=[(60,35,"Feasible Region",8)])

#Question 6
#shadow price
model= Model(GLPK.Optimizer)
#model = Model(Xpress.Optimizer)
# Decision Variables
# Create one variable for each Decision Variables
@variable(model,  y1 >= 0 )
@variable(model, y2 >= 0 )
# Constraints
@constraint(model, 6y1 + y2 >=5)
@constraint(model, 4y1 + 2y2 >=4)
# Objective function:
@objective(model, Min, 24y1 + 6y2)
optimize!(model)

println("The problem has $(termination_status(model)) solution")

println("y1 value: ",value(y1))
println("y2 value: ",value(y2))
println("objective value: ",objective_value(model))
