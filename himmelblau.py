from function import Function
import numpy as np


class Himmelblau(Function):
    def __init__(self):
        pass

    def function(self, position):
        """Himmelblau's function

        position -- vector of 2 real values
        """

        super().function(position, 2)

        x = self.x
        y = self.y

        value = (x**2 + y - 11) ** 2 + (x + y**2 - 7) ** 2
        return value

    def gradient(self, position):
        """Himmelblau's gradient

        position -- vector of 2 real values
        """
        super().gradient(position, 2)

        x = self.x
        y = self.y

        value = np.array(
            [
                4 * (x**3) + 4 * x * y - 42 * x + 2 * (y**2) - 14,
                2 * (x**2) + 4 * x * y + 4 * (y**3) - 26 * y - 22,
            ]
        ).reshape((2, 1))
        return value

    def hessian(self, position):
        """Himmelblau's hessian

        position -- vector of 2 real values
        """
        super().hessian(position, 2)

        x = self.x
        y = self.y

        value = np.array(
            [
                [12 * (x**2) + 4 * y - 42, 4 * x + 4 * y],
                [4 * x + 4 * y, 4 * x + 12 * (y**2) - 26],
            ]
        )
        return value
