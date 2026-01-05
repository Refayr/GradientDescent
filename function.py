import numpy as np


class Function:
    def __init__(self):
        pass

    def checkVector(self, vector, dimension):
        """Verify whether a vector is defined with the wanted dimension

        vector -- a vector to verify
        dimension -- dimension wanted (vector belongs to R^dimension)
        """
        if vector.shape == (dimension, 1):
            return vector
        elif vector.shape == (1, dimension):
            return np.reshape(vector, (dimension, 1))

        raise TypeError(
            f"Bad vector, should be {dimension}✖1 matrix but vector {vector} got"
        )
        return False

    def function(self, position, dimensions):
        """Base function

        position -- vector of real values
        dimensions -- number of values expected
        """
        position = self.checkVector(position, dimensions)

        self.x = position[0, 0]
        self.y = position[1, 0]

    def gradient(self, position, dimensions):
        """Gradient of the base function

        x -- vector of real values
        dimensions -- number of values expected
        """
        position = self.checkVector(position, dimensions)

        self.x = position[0, 0]
        self.y = position[1, 0]

    def hessian(self, position, dimensions):
        """Hessian of the base function

        x -- vector of real values
        dimensions -- number of values expected
        """
        position = self.checkVector(position, dimensions)

        self.x = position[0, 0]
        self.y = position[1, 0]
