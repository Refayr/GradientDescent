#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *
#pagebreak()

= Conclusion

/*#option-style(type: option.type)[
  This final chapter summarizes the project outcomes, comparing them with the initial objectives. It also reflects on encountered difficulties and discusses possible improvements or future developments.

  Key elements:
  - *Summarize the results* – What are the key takeaways from the project?
  - *Compare with objectives* – Did the project meet its original goals? Why or why not?
  - *Reflect on challenges* – What were the biggest difficulties, and what was learned?
  - *Discuss future work* – What are possible improvements or next steps?
]*/

This project shows that not only the implementation of the stepsize algorithm is important but also the starting point of the gradient descent.
The exact stepsize gives poor results and its algorith might be refactored, and its parameters should be fine tuned.

== Further movement
A best practise would be to handle local minimums by saving their location and then hoping outside in order to try to reach the global minimum. We could also try many more starting locations in order to check all the possible local minimums and so to enlighten the global minimum.
