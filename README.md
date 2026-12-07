# MATLAB Practice

This repository is my collection of MATLAB scripts for self-practice. I use these exercises to explore numerical and symbolic methods, compare their results, and visualize the math with plots and simulations.

## What I practiced

| Topic | What you'll find | Start here |
| --- | --- | --- |
| [MATLAB fundamentals](fundamentals/) | Vector and matrix operations, plotting, loops, and symbolic calculations | [Vectors, array operations, and plotting](fundamentals/vectors_array_operations_and_plotting.m) |
| [Calculus](calculus/) | Level sets, gradients, line integrals, midpoint Riemann sums, and surface flux | [Midpoint Riemann sums over a triangle](calculus/midpoint_riemann_sums_over_triangle.m) |
| [Differential equations](differential_equations/) | Oscillators, pendulum approximations, predator–prey models, and falling objects with drag | [Oscillator damping regimes](differential_equations/oscillator_damping_regimes.m) |
| [Linear algebra](linear_algebra/) | Column independence, orthogonal projections, and weighted least squares | [Weighted least-squares projections](linear_algebra/weighted_least_squares_projections.m) |
| [Data fitting](data_fitting/) | Noisy measurements, exponential fits, and least-squares regression | [Noisy data and exponential fitting](data_fitting/noisy_data_and_exponential_fitting.m) |

## Run a script

From the repository folder in MATLAB, run this example to compare undamped, underdamped, critically damped, and overdamped oscillations:

```matlab
run('differential_equations/oscillator_damping_regimes.m')
```

Some exercises use Symbolic Math Toolbox, prompt for input, or save figures. Scripts with several exercises can also be run one section at a time in the MATLAB Editor.

For the data-dependent exercises, place the original `MES1E6.xlsx` and `MES3E4.xlsx` workbooks in `data_fitting/`, and `Ex7.mat` in `linear_algebra/`.

[Autosaves](autosaves/) contains earlier `.asv` drafts. [Scratch](scratch/) contains a placeholder command and a `savepath` experiment that attempts to save the MATLAB search path.
