
# GitOps Workflow

library(DiagrammeR)

grViz("
digraph GitOps {

  graph [layout = dot, rankdir = LR]

  node [
    shape = box,
    style = filled,
    fontcolor = white,
    color = black
  ]

  Git [label = 'Git Repository', fillcolor = '#2874A6']
  CI [label = 'CI Pipeline', fillcolor = '#239B56']
  Build [label = 'Build and Test', fillcolor = '#D68910']
  Deploy [label = 'Automated Deployment', fillcolor = '#8E44AD']
  Monitor [label = 'Monitoring', fillcolor = '#C0392B']

  Git -> CI
  CI -> Build
  Build -> Deploy
  Deploy -> Monitor
  Monitor -> Git [label = 'Feedback']
}
")
