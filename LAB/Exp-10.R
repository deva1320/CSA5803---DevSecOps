
# Infrastructure as Code Architecture

library(DiagrammeR)

grViz("
digraph IaC {

  graph [layout = dot, rankdir = TB]

  node [
    shape = box,
    style = filled,
    fontcolor = white,
    color = black
  ]

  Code [label = 'IaC Configuration', fillcolor = '#2874A6']
  Validate [label = 'Code Validation', fillcolor = '#239B56']
  Provision [label = 'Infrastructure Provisioning', fillcolor = '#D68910']
  Cloud [label = 'Cloud Infrastructure', fillcolor = '#8E44AD']
  Monitor [label = 'Security Monitoring', fillcolor = '#C0392B']

  Code -> Validate
  Validate -> Provision
  Provision -> Cloud
  Cloud -> Monitor
}
")
