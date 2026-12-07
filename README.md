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

Some exercises use Symbolic Math Toolbox, prompt for input, or save figures. Scripts with several exercises can also be run one section at a time in the MATLAB Editor.

For the data-dependent exercises, place `MES1E6.xlsx` and `MES3E4.xlsx` workbooks in `data_fitting/`, and `Ex7.mat` in `linear_algebra/`.

[Autosaves](autosaves/) contains earlier `.asv` drafts and a `savepath` experiment that attempts to save the MATLAB search path.

## Selected MATLAB plots### Outward normals on a sphere

![A colored 3D sphere with arrows pointing outward from its surface](images/sphere-outward-normals.png)

The arrows follow the outward unit normals used to calculate flux through the sphere. [MATLAB script](calculus/paraboloid_surface_area_and_spherical_flux.m)

### Expansion and rotation in vector fields

![Three arrow plots showing a field that expands, one that rotates, and their sum](images/vector-fields.png)

The same arrow scale makes it possible to compare the expanding field, the rotating field, and their sum side by side. [MATLAB script](calculus/vector_fields_and_midpoint_double_integration.m)

### Three oscillator damping regimes

![Displacement over time for undamped, overdamped, and critically damped oscillators](images/oscillator-damping.png)

The undamped oscillator keeps moving, while the overdamped and critically damped models return to equilibrium at different rates. [MATLAB script](differential_equations/oscillator_damping_regimes.m)
