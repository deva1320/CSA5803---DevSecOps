library(DiagrammeR)

grViz("
digraph DevSecOps {

  graph [layout = circo,
         bgcolor = white,
         label = 'DevSecOps Lifecycle',
         fontsize = 25,
         labelloc = t]

  node [shape = circle,
        style = 'rounded,filled',
        fontname = Arial,
        fontcolor = white,
        fontsize = 12,
        width = 2.5,
        height = 0.9]

  edge [color = '#475569',
        penwidth = 2,
        arrowsize = 0.8]

  Plan [label = 'PLANNING\\nThreat Modeling\\nSecurity Requirements',
        fillcolor = '#2563EB']

  Code [label = 'CODING\\nSecure Coding\\nStatic Code Analysis',
        fillcolor = '#0891B2']

  Build [label = 'BUILDING\\nDependency Scanning\\nSecret Detection',
         fillcolor = '#0D9488']

  Test [label = 'TESTING\\nVulnerability Testing\\nDAST and SAST',
        fillcolor = '#16A34A']

  Release [label = 'RELEASE\\nSecurity Approval\\nArtifact Signing',
           fillcolor = '#CA8A04']

  Deploy [label = 'DEPLOYMENT\\nSecure Configuration\\nAccess Control',
          fillcolor = '#EA580C']

  Operate [label = 'OPERATION\\nPatch Management\\nRuntime Protection',
           fillcolor = '#DC2626']

  Monitor [label = 'MONITORING\\nLog Analysis\\nThreat Detection',
           fillcolor = '#7C3AED']

  Plan -> Code -> Build -> Test -> Release ->
  Deploy -> Operate -> Monitor -> Plan
}
")