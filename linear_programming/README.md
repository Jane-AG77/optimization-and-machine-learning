GLPK Optimization Results: 
x1 value: 2.3026315789473686
x2 value: 9.539473684210526
objective value: 26.611842105263158

x1 value: 2.3026315789473686
x2 value: 9.539473684210526
objective value: 26.611842105263158

x1 value: 10.000000000000002
x2 value: 9.999999999999998
objective value: 70.0

x1 value: 0.8205128205128205
x2 value: 1.8974358974358976
objective value: 0.517948717948718

x1 value: 50.0
x2 value: 120.0
objective value: 170.0

x1 value: 0.5161290322580646
x2 value: 196.7741935483871
objective value: 378.87096774193554


GLPK and graphical optimization Results:
Q1: 
a) The problem has OPTIMAL solution
y1 value: 0.0
y2 value: 0.0
y3 value: 1.4
objective value: 4.199999999999999

b) The problem has OPTIMAL solution
x1 value: 0.6
x2 value: 0.0
objective value: 4.2

Q2:
a) The problem has INFEASIBLE solution
x1 value: 0.6
x2 value: 0.0
objective value: 4.2

b) Unbounded
y1 value: 0.25
y2 value: -1.0
y3 value: 0.0
objective value: -3.25

Q3:
a) Unbounded
x1 value: 0.4
x2 value: 1.0
objective value: 3.8000000000000003

b)Infeasible
y1 value: 0.0
y2 value: 0.0
objective value: 4.199999999999999

Q4: 
a) Feasible
Objective = 12.0
y1 value: 3.0
y2 value: 0.0
y3 value: 0.0
objective value: 12.0

b) Feasible
Objective = 12.0
x1 value: 0.0
x2 value: 0.0
x3 value: 4.0
objective value: 12.0

Interpretation: 
Dual:
objective equation maximize 20y1 + 16y2 + 10y3
y1 free, y2 <=0, y3 >= 0
constraints:
4y1 + 2y2 + y3 <= 1
2y1 + y2 - 2y3 >= 2
3y1 + y2 + 2y3 >= 1
2y1 + y2 + 4y3 = 3

A dual problem is infeasible when the primal is unfeasible or unbounded.
An example of a problem where the primal is unbounded is maximizing profits 
where the only constraints are creating a minimum number of products
ie products x1 sold for 6 dollars and x2 sold for 10 dollars
max: 6x1 + 10x2
x1 >=0, x2 >=0, x1 + x2 >= 10

Q6:
The problem has OPTIMAL solution
y1 value: 0.75
y2 value: 0.5000000000000001
objective value: 21.0
Interpretation: This means that the shadow price of an additional hour on the assembly machine is .75 and the shadow price of an additional 
hour on a testing machine is .5
