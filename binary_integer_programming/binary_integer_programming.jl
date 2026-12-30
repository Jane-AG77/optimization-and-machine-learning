#=
Binary Integer Programming and Constraint Satisfaction

Acadmic project completed during Optimization at UCD, Spring 2026

Seating assignment problem involving 12 guests and three tables using binary integer programming.

Kep concepts: Binary decision variables, integer programming, constraint satisfaction, mathematical modeling, JuMP, GLPK
=#

using JuMP
using GLPK

#create model and set variables
model= Model(GLPK.Optimizer)
@variable(model,  Sean[1:3], Bin) 
@variable(model,  Liam[1:3], Bin) 
@variable(model,  Oisin[1:3], Bin) 
@variable(model,  Conor[1:3], Bin) 
@variable(model,  Declan[1:3], Bin) 
@variable(model,  Finn[1:3], Bin) 
@variable(model,  Aoife[1:3], Bin) 
@variable(model,  Siobhan[1:3], Bin) 
@variable(model,  Niamh[1:3], Bin) 
@variable(model,  Maeve[1:3], Bin) 
@variable(model,  Ciara[1:3], Bin) 
@variable(model,  Roisin[1:3], Bin) 

#set names
names = [Sean, Liam, Oisin, Conor, Declan, Finn, Aoife, Siobhan, Niamh, Maeve, Ciara, Roisin]
justNames = ["Sean", "Liam", "Oisin", "Conor", "Declan", "Finn", "Aoife", "Siobhan", "Niamh", "Maeve", "Ciara", "Roisin"]

#set constraints 
#ensure each guest is assigned to one table
for i in 1:12
    @constraint(model, names[i][1] + names[i][2] + names[i][3] == 1)
end

#ensure specific guests are seated together
@constraint(model, names[1] == names[7])
@constraint(model, names[2] == names[8])
@constraint(model, names[3] == names[9])
@constraint(model, names[4] == names[10])

#ensure specific guests are not seated together 
for i in 1:3
    @constraint(model, names[1][i] + names[2][i] <= 1)
    @constraint(model, names[8][i] + names[9][i] <= 1)
    @constraint(model, names[5][i] + names[6][i] <= 1)
    @constraint(model, names[7][i] + names[11][i] <= 1)
    @constraint(model, names[4][i] + names[3][i] <= 1)
    @constraint(model, names[5][i] + names[11][i] <= 1)
    @constraint(model, names[7][i] + names[12][i] <= 1)
    @constraint(model, sum(names[j][i] for j=1:12) <= 4)
end

#optimize and print table members
optimize!(model)
one = []
two = []
three = []
for i in 1:12
    if(value(names[i][1])==1)
        push!(one, justNames[i])
    elseif(value(names[i][2])==1)
        push!(two, justNames[i])
    else
        push!(three, justNames[i])
    end
end

println("Table 1: ", one[1], ", ", one[2], ", ", one[3], ", ", one[4])
println("Table 2: ", two[1], ", ", two[2], ", ", two[3], ", ", two[4])
println("Table 3: ", three[1], ", ", three[2], ", ", three[3], ", ", three[4])
