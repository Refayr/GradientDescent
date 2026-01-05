# Gradient Descent

## 🚀 How to Run

### Prerequisites
```bash
pip install numpy
```

### Launch the gradient descents
```bash
python gradient_descent.py
```
**Output:**
- Shows the results in the terminal

### Store the results
```bash
python gradient_descent.py > output.txt
```
**Output:**
- Store all the results in the file `output.txt`

### Tweaks
The lines 165-167 launch the gradient descent with exact stepsize of the Rosenbrock's function starting from (pi+1, pi-1). But the stepsize computation never finishes. To go futher and see the next computations, please consider comment these lines:
```python
positions, stepSizes = gradientDescent(
    startTilda, rosenbrockFn, efficientStepSize, threshold=0.00000000000001
)
```
