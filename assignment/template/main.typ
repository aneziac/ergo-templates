#import "@local/ergo:0.2.0": *
#import "@local/superTemplate:0.4.0": *
#import "@local/ergo-assignment:0.1.0": *

#import math_mod:    *
#import physics_mod: *
// #import cs_mod:      *
// #import pstat_mod:   *

#show: ergo-init.with(
  colors: ergo-colors.woodland,
  styles: ergo-styles.tab2
)
#show: assignment.with(
  [Homework 1],
  "Author",
  datetime.today(),
  box: true
)
#set  heading(numbering: "1.A")
#set  enum(numbering: "(i)")
#show math.equation: set block(breakable: true)

#prob[

][

]
