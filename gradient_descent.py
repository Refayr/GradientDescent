import numpy as np
import math
from rosenbrock import Rosenbrock
from himmelblau import Himmelblau


def norm(vector):
    """Return the norm_2 of a given vector
    vector -- a vector
    """

    normSq = norm2(vector)

    print(normSq)
    return math.sqrt(normSq)


def norm2(vector):
    """Return the squared norm_2 of a given vector (really faster than the squared root version)

    vector -- a vector
    """

    norm2 = 0.0
    for line in vector:
        for coord in line:
            norm2 += coord**2

    return norm2


def goldsteinArmijoAlgorithm(
    position, fn, d, delta=0.01, sigma=0.4, beta1=0.1, beta2=0.9, gamma=0.6
):
    """Compute the Armijo exact stepsize

    0 < sigma < gamma
    0 < beta1 < beta2 < 1
    position -- position from where we try to find a stepsize to move
    fn -- function (and its gradient)
    d -- direction where we want to advance
    """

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

    return stepSize


def efficientStepSize(position, fn, d):
    return goldsteinArmijoAlgorithm(
        position, fn, d, delta=0.01, sigma=0.4, beta1=0.1, beta2=0.9, gamma=0.6
    )


def fixedStepSize(position, fn, d):
    return 1


def gradientDescent(start, fn, stepSize, threshold=0.00000000000001):
    """Steepest Descent algorithm

    start -- starting position
    fn -- function (and its gradient) from which one search for a minimum
    stepSize -- function giving the stepsize
    threshold -- an epsilon correction for finding gradient==0
    """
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
            f"position: {positions[-2].reshape((1, 2))}   value: {fn.function(positions[-2])}   direction: {directions[-1].reshape((1, 2))}  stepsize: {stepSizes[-1]}"
        )

    bad = "bad " if abs(fn.function(positions[-1])) > threshold else ""
    print(
        f"position: {positions[-1].reshape((1, 2))}   value: {fn.function(positions[-1])}       ⬅ {bad}minimum found in {len(directions)} steps"
    )

    return positions, stepSizes


def direction(position, fn):
    """Returns a direction where gradient < 0

    position -- position at current step
    fn -- function (and its gradient) from which one search for a minimum
    """
    d = -np.linalg.inv(fn.hessian(position)) @ fn.gradient(position).reshape((2, 1))
    return d


start = np.array([0, 0]).reshape((2, 1))
startTilda = np.array([math.pi + 1, math.pi - 1]).reshape((2, 1))
rosenbrockFn = Rosenbrock()
himmelblauFn = Himmelblau()

print("######################################")
print("######### CONSTANT STEPSIZE ##########")
print("######################################")

print(
    "========== Finding the lowest value of Rosenbrock's function starting from [0, 0] ==========="
)
positions, stepSizes = gradientDescent(
    start, rosenbrockFn, fixedStepSize, threshold=0.00000000000001
)
print(
    "========== Finding the lowest value of Rosenbrock's function starting from [pi+1, pi-1] ==========="
)
positions, stepSizes = gradientDescent(
    startTilda, rosenbrockFn, fixedStepSize, threshold=0.00000000000001
)
print("=============================")
print(
    "========== Finding the lowest value of Himmelblau's function starting from [0, 0] ==========="
)
positions, stepSizes = gradientDescent(
    start, himmelblauFn, fixedStepSize, threshold=0.00000000000001
)
print(
    "========== Finding the lowest value of Himmelblau's function starting from [pi+1, pi-1] ==========="
)
positions, stepSizes = gradientDescent(
    startTilda, himmelblauFn, fixedStepSize, threshold=0.00000000000001
)

print("##########################################")
print("######### NON-CONSTANT STEPSIZE ##########")
print("##########################################")

print(
    "========== Finding the lowest value of Rosenbrock's function starting from [0, 0] ==========="
)
positions, stepSizes = gradientDescent(
    start, rosenbrockFn, efficientStepSize, threshold=0.00000000000001
)
print(
    "========== Finding the lowest value of Rosenbrock's function starting from [pi+1, pi-1] ==========="
)
# positions, stepSizes = steepestDescent(
#    startTilda, rosenbrockFn, efficientStepSize, threshold=0.00000000000001
# )
print("=============================")
print(
    "========== Finding the lowest value of Himmelblau's function starting from [0, 0] ==========="
)
positions, stepSizes = gradientDescent(
    start, himmelblauFn, efficientStepSize, threshold=0.00000000000001
)
print(
    "========== Finding the lowest value of Himmelblau's function starting from [pi+1, pi-1] ==========="
)
positions, stepSizes = gradientDescent(
    startTilda, himmelblauFn, efficientStepSize, threshold=0.00000000000001
)
