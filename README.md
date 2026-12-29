# GR Framework Documentation

This repository contains the documentation for the GR framework, hosted at [gr-framework.org](https://gr-framework.org).

If you want to build the documentation locally, you will need the following tools:

- Python 3.6+
- Julia 0.6+
- Doxygen 1.8+
- cargo (Rust)
- make

You can then clone this repository and run `make` in its root directory, which will build the documentation in the `build` subdirectory.

## GRUtils

The pages about the Julia module `GR.GRUtils` in `src/grutils` include docstrings and figures that are generated with GR.jl, and are kept under version control. Run the following command to update them after updating the submodule `GR.jl`, or changing the examples in `src/grutils/examples` (this requires Julia 1.9+, and an environment where the same version of GR is installed):

```
julia --project=<environment> src/gen-grutils-rst.jl
```

