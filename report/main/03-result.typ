#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *
#pagebreak()

= Result

== Constant stepsize (1)

=== Rosenbrock's function

==== Starting from $vec(0, 0)$
The global minimum is found in 5 steps:

+ position: $vec(0, 0)$ value: 1 direction: $vec(1., 0.)$
+ position: $vec(1., 0.)$ value: 100.0 direction: $vec(0., 1.)$
+ position: $vec(1., 1.)$ value: 4.930380657631324e-30 direction: $vec(0.00000000e+00, -2.84217094e-16)$
+ position: $vec(1., 1.)$ value: 1.232595164407831e-30 direction: $vec(0.00000000e+00, 1.42108547e-16)$
+ position: $vec(1., 1.)$ value: 0.0 direction: $vec(0., 0.)$
+ position: $vec(1., 1.)$ value: 0.0

==== Starting from $vec(pi+1, pi-1)$
The global minimum is found in 6 steps:

+ position: $vec(4.14159265, 2.14159265)$ value: 22543.473305841893 direction: $vec(-1.04606800e-03, 1.50025323e+01)$
+ position: $vec(4.14054659, 17.14412493)$ value: 9.863032856359638 direction: $vec(-3.13985942, -26.00146733)$
+ position: $vec(1.00068716, -8.85734239)$ value: 9719.43046561176 direction: $vec(-3.48328834e-07, 9.85871649e+00)$
+ position: $vec(1.00068682, 1.0013741)$ value: 4.7171497061280574e-07 direction: $vec(-0.00068682, -0.00137457)$
+ position: $vec(1., 0.99999953)$ value: 2.2251501331654064e-11 direction: $vec(-3.35224063e-14, 4.71714903e-07)$
+ position: $vec(1., 1.)$ value: 0.0 direction: $vec(0., 0.)$
+ position: $vec(1., 1.)$ value: 0.0

=== Himmelblau's function

==== Starting from $vec(0, 0)$
#text(fill: red, "The algorithm is stuck in a local minimum in 6 steps:")

+ position: $vec(0, 0)$ value: 170 direction: $vec(-0.33333333, -0.84615385)$
+ position: $vec(-0.33333333, -0.84615385)$ value: 181.50064168483226 direction: $vec(0.06257271, -0.07299754)$
+ position: $vec(-0.27076062, -0.91915139)$ value: 181.61639221856336 direction: $vec(-8.57671044e-05, -3.87689191e-03)$
+ position: $vec(-0.27084639, -0.92302828)$ value: 181.61652152170853 direction: $vec(1.79500819e-06, -1.02755481e-05)$
+ position: $vec(-0.27084459, -0.92303856)$ value: 181.6165215225827 direction: $vec(1.09820157e-11, -7.64736105e-11)$
+ position: $vec(-0.27084459, -0.92303856)$ value: 181.6165215225827 direction: $vec(1.04904070e-16, -2.40441071e-16)$
+ position: $vec(-0.27084459, -0.92303856)$ #text(fill: red, "value: 181.6165215225827")

==== Starting from $vec(pi+1, pi-1)$
A global minimum is found in 7 steps:

+ position: $vec(4.14159265, 2.14159265)$ value: 71.78280336420983 direction: $vec(-0.77934025, -0.25885344)$
+ position: $vec(3.36225241, 1.88273921)$ value: 4.793727363846097 direction: $vec(-0.30820663, 0.09310799)$
+ position: $vec(3.05404578, 1.9758472)$ value: 0.0935974322796864 direction: $vec(-0.05261967, 0.0237238)$
+ position: $vec(3.00142611, 1.999571)$ value: 6.617556601687792e-05 direction: $vec(-0.00142502, 0.00042854)$
+ position: $vec(3.00000108, 1.99999954)$ value: 3.714772894690323e-11 direction: $vec(-1.08472275e-06, 4.60851776e-07)$
+ position: $vec(3., 2.)$ value: 1.178432684630171e-23 direction: $vec(-6.04006658e-13, 1.94589986e-13)$
+ position: $vec(3., 2.)$ value: 7.888609052210118e-31 direction: $vec(-3.86164530e-17, 2.31698718e-16)$
+ position: $vec(3., 2.)$ value: 0.0

== Non-constant stepsize (Goldstein-Armijo algorithm)

#warningbox()[The minimum is really long to find with the exact stepsize. The algorithm might be fixed...]

=== Rosenbrock's function

==== Starting from $vec(0, 0)$
The global minimum is found in 109 steps:
- position: $vec(0, 0)$ value: 1 direction: $vec(1., 0.)$ stepsize: 0.12
- $dots.v$
- position: $vec(1., 1.)$ value: 3.315680992257065e-30

==== Starting from $vec(pi+1, pi-1)$
The algorithm never find the minimum from this starting point (the stepsize computation is stuck).

=== Himmelblau's function

==== Starting from $vec(0, 0)$
A global minimum is found in 64 steps:
- position: $vec(0, 0)$ value: 170 direction: $vec(-0.33333333, -0.84615385)$ stepsize: -1.68896661
- $dots.v$
- position: $vec(3., 2.)$ value: 0.0

==== Starting from $vec(pi+1, pi-1)$
A global minimum is found in 67 steps:
- position: $vec(4.14159265, 2.14159265)$ value: 71.78280336420983 direction: $vec(-0.77934025, -0.25885344)$ stepsize: 1.04902854
- $dots.v$
- position: $vec(3., 2.)$ value: 0.0
