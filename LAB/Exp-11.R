
# Identity and Access Management (IAM)

library(DiagrammeR)

grViz("
digraph IAM {

  graph [layout = dot, rankdir = LR]

  node [
    shape = box,
    style = filled,
    fontcolor = white,
    color = black
  ]

  User [label = 'User', fillcolor = '#2874A6']
  Role [label = 'Role', fillcolor = '#239B56']
  Permission [label = 'Permission', fillcolor = '#D68910']
  Resource [label = 'Resource', fillcolor = '#8E44AD']

  User -> Role
  Role -> Permission
  Permission -> Resource
}
")
