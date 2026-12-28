
# Shift-Left Security Workflow

library(DiagrammeR)

grViz("
digraph ShiftLeft {

  graph [layout = dot, rankdir = LR]

  node [
    shape = box,
    style = filled,
    fontcolor = white,
    color = black
  ]

  Plan [label = 'Planning\\nThreat Modeling', fillcolor = '#2874A6']
  Code [label = 'Coding\\nSecure Coding', fillcolor = '#239B56']
  Build [label = 'Building\\nDependency Scanning', fillcolor = '#D68910']
  Test [label = 'Testing\\nSecurity Testing', fillcolor = '#8E44AD']
  Deploy [label = 'Deployment\\nSecure Release', fillcolor = '#C0392B']

  Plan -> Code -> Build -> Test -> Deploy
}
")
