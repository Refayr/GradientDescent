from function import Function
import numpy as np


class Rosenbrock(Function):
    def __init__(self):
        pass

    def function(self, position):
        """Rosenbrock's function

        position -- vector of 2 real values
        """

        super().function(position, 2)

        x = self.x
        y = self.y

        value = (1 - x) ** 2 + 100 * (y - x**2) ** 2
        return value

    def gradient(self, position):
        """Rosenbrock's gradient

        position -- vector of 2 real values
        """
        super().gradient(position, 2)

        x = self.x
        y = self.y

        value = np.array(
            [
                400 * (x**3) - 400 * x * y + 2 * x - 2,
                200 * y - 200 * (x**2),
            ]
        ).reshape((2, 1))
        return value

    def hessian(self, position):
        """Rosenbrock's hessian

        position -- vector of 2 real values
        """
        super().hessian(position, 2)

        x = self.x
        y = self.y

        value = np.array(
            [
                [1200 * (x**2) - 400 * y + 2, -400 * x],
                [-400 * x, 200],
            ]
        )
        return value
