#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *
#pagebreak()

= Method

== Libraries used
//#rocketbox()[NumPy, KaggleHub, YFinance and Pandas are directly handled by the Dataset class]
- NumPy: array manipulation

These are the version of the libraries used to develop our project:

#raw(lang: "toml", "[dependencies]
python = \">=3.10,<3.11\"
numpy = \">=1.19.5,<2\"")

== Functions
#image("/resources/img/functions.png", width: 7cm)
Dataset is composed of data scraped from two websites: Kaggle and Yahoo! Finance. Is has been processed and saved on the computer as a coma separated values (.csv) file.

=== Rosenbrock's function
#image("/resources/img/Rosenbrock_function.svg", width: 7cm)
- $f(x, y) = (1 - x)^2 + 100(y-x^2)^2$
- $nabla f(x, y) = vec(400 * x^3 - 400x y + 2x - 2, 200y - 200x^2)$
- $cal(H)f(x, y) = mat(1200 * x^2 - 400 y + 2, -400 x;-400 x, 200)$
- According to #link(
    "https://en.wikipedia.org/wiki/Rosenbrock_function",
  )[Wikipedia], this function admits a unique global minimum at $f(1, 1^2) = 0$

=== Himmelblau's function
#image("/resources/img/Himmelblau_function.svg", width: 7cm)
- $g(x, y) = (x^2 + y - 11)^2 + (x + y^2 - 7)^2$
- $nabla g(x, y) = vec(4 x^3 + 4 x y - 42 x + 2 y^2 - 14, 2 x^2 + 4 x y + 4 y^3 - 26 y - 22)$
- $cal(H)g(x, y) = mat(12 x^2 + 4 y - 42, 4 x + 4 y; 4 x + 4 y, 4 x + 12 y^2 - 26)$
- According to #link(
    "https://en.wikipedia.org/wiki/Himmelblau%27s_function",
  )[Wikipedia], this function admits four global minimums:
  - $g(3, 2) = 0$
  - $g(-2.805118, 3.13132) = 0$
  - $g(-3.779310, -3.283186) = 0$
  - $g(3.584428, -1.848126) = 0$

== Algorithm implementation

=== Choosing a direction

#raw(lang: "python", "def direction(position, fn):
    \"\"\"Returns a direction where gradient < 0

    position -- position at current step
    fn -- function (and its gradient) from which one search for a minimum
    \"\"\"
    d = -np.linalg.inv(fn.hessian(position)) @ fn.gradient(position).reshape((2, 1))
    return d")

This algorithm does the following: $d = -(cal(H)f(x, y))^(-1) times nabla f(x, y)$ in order to find out the best direction to follow.

=== Choosing a stepsize

==== Constant stepsize
The constant stepsize is 1 in this implementation of the gradient descent.

==== Non-constant stepsize
The most efficient stepsize is calculated from the _Goldstein-Armijo algorithm_.

#raw(lang: "python", "def goldsteinArmijoAlgorithm(
    position, fn, d, delta=0.01, sigma=0.4, beta1=0.1, beta2=0.9, gamma=0.6
):
    \"\"\"Compute the Armijo exact stepsize

    0 < sigma < gamma
    0 < beta1 < beta2 < 1
    position -- position from where we try to find a stepsize to move
    fn -- function (and its gradient)
    d -- direction where we want to advance
    \"\"\"

    stepSize = -gamma * ((fn.gradient(position).T @ d) / (norm2(d)))
    while fn.function(position + stepSize * d) > fn.function(
        position
    ) + delta * stepSize * (fn.gradient(position).T @ d):
        # Check the decrease condition
        while fn.function(position + stepSize * d) > fn.function(
            position
        ) + sigma * stepSize * (fn.gradient(position).T @ d):
            stepSize *= beta1
        # Check the curvature condition
        while (fn.gradient(position + stepSize * d).T @ d) < gamma * (
            fn.gradient(position).T @ d
        ):
            stepSize /= beta2

    return stepSize")
- Values for the parameters are arbitrary chosen.
- The first stepsize is: $tau_0 = -gamma (nabla f(x, y)^T d) / (norm(d)^2)$
- Afterwards, one check if $f(dot + tau_0 d) <= f(x, y) + delta tau_0 nabla f(x, y)^T d$
- If not, one take another $tau in [beta_1 tau_0, beta_2 tau_0]$

=== Gradient descent

#raw(lang: "python", "def gradientDescent(start, fn, stepSize, threshold=0.00000000000001):
    \"\"\"Steepest Descent algorithm

    start -- starting position
    fn -- function (and its gradient) from which one search for a minimum
    stepSize -- function giving the stepsize
    threshold -- an epsilon correction for finding gradient==0
    \"\"\"
    positions = [start]
    stepSizes = []
    directions = []

    lastPosition = positions[-1]
    while norm2(fn.gradient(lastPosition)) >= threshold**2:
        lastPosition = positions[-1]

        newDirection = direction(lastPosition, fn)
        newStepSize = stepSize(lastPosition, fn, newDirection)
        newPosition = lastPosition + newStepSize * newDirection
        positions.append(newPosition)
        directions.append(newDirection)
        stepSizes.append(newStepSize)

        print(
            f\"position: {positions[-2].reshape((1, 2))}   value: {fn.function(positions[-2])}   direction: {directions[-1].reshape((1, 2))}  stepsize: {stepSizes[-1]}\"
        )

    bad = \"bad \" if abs(fn.function(positions[-1])) > threshold else \"\"
    print(
        f\"position: {positions[-1].reshape((1, 2))}   value: {fn.function(positions[-1])}       ⬅ {bad}minimum found in {len(directions)} steps\"
    )

    return positions, stepSizes")

- As computers are never exacts, a little threshold is set to avoid gradient being stuck near 0 but never reach it.
- The direction is computed as stated before.
- The stepsize is computed as stated before (constant or exact stepsize)
- The next position is computed by adding the product of the last two values to the previous position.
- As we know that the minimums are 0 for both functions, we can say if the final position found (with $nabla f(x, y) = 0$) it a good (global) or a bad (local) minimum.
