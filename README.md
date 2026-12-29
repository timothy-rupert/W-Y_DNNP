# W-Y DNN potential

`W-Y-DNNP.pb` is the frozen DeePMD model for tungsten and solvent-rich tungsten-yttrium alloys. The model type order is W, Y.

## How to cite

If you use this potential in your research, please cite the accompanying paper.

> Noah Oyeniran, Prince Sharma, Jason R. Trelewicz, Jaime Marian, Michael L. Falk, and Timothy J. Rupert. Development and elevated temperature benchmarking of a deep neural network interatomic potential for W-Y alloys. Manuscript.

The journal citation and DOI will be added here when available.

## Archived benchmarks

The [benchmark data](benchmarks/) come from the original study. No new calculations are needed to inspect them.

| System at 0 K | DNN lattice parameter (Å) | DFT lattice parameter (Å) |
| --- | ---: | ---: |
| BCC W | 3.1675 | 3.1741 |
| Periodic W₁₅Y (6.25 at.% Y) | 3.2049 | 3.2025 |

For BCC W, the potential reproduces the equilibrium lattice parameter within 0.21% of DFT. [W_eos.csv](benchmarks/W_eos.csv) contains all 11 DFT and 13 DNN points from 54-atom supercells. The method column distinguishes DFT (this work) from DNN potential (this work). Both curves describe pure W. Plot relative_meV_atom against a_A, grouping by method. Each curve uses its own fitted minimum as the energy reference. The fit_a0_A column gives the equilibrium lattice parameter from a third-order Birch–Murnaghan fit.

For the periodic W₁₅Y cell, the difference is less than 0.1%. Atomic arrangement matters. At the same composition, random substitution gave 3.1974 Å with the DNN potential. Use the periodic configuration when comparing with the [DFT calculation by Jiang and Liu (2016)](https://rmme.ijournals.cn/rmme/article/html/20150551). Both comparisons are in [lattice_parameters.csv](benchmarks/lattice_parameters.csv).

At 300 K, the mean volume increased from 15.955 Å³/atom for pure W to 16.180 Å³/atom for nominal W–3 at.% Y. [bulk_300K.csv](benchmarks/bulk_300K.csv) summarizes three velocity initializations per system at zero target pressure. The alloy used one substitutional arrangement. The reported scatter covers velocity sampling only.

These benchmarks assess bulk lattice parameters and volumes. They do not establish accuracy for other properties or configurations.

## Running the LAMMPS examples

These optional examples illustrate direct 0 K relaxation. They use different cell sizes and procedures from the equation-of-state fits and finite-temperature runs above. The input files and structures were checked in LAMMPS with a zero-interaction substitute. The packaged examples have not been rerun with DeePMD.

Use a LAMMPS executable with the DeePMD pair style and TensorFlow support for frozen .pb models. If your installation uses a plugin, load it before the pair_style command or configure automatic loading. See the [DeePMD installation guide](https://docs.deepmodeling.com/projects/deepmd/en/stable/install/install-lammps.html).

Download the entire repository and keep the directory structure intact. From the repository root, run these commands in a Linux or macOS shell. Substitute your executable name for lmp if needed.

    (cd examples/W && lmp -in in.W)
    (cd examples/WY && lmp -in in.WY)

Each directory contains its own initial.data and input script. Both scripts use metal units and read ../../W-Y-DNNP.pb. Type 1 is W and type 2 is Y. Both data files declare two types, including the pure W case, which contains no type 2 atoms.

| Example | W atoms | Y atoms | Y content |
| --- | ---: | ---: | ---: |
| Pure BCC W | 1024 | 0 | 0 at.% |
| BCC W-3 at.% Y | 993 | 31 | 3.027 at.% |

Both examples start from an 8 × 8 × 8 array of conventional BCC cells with a lattice parameter of 3.17 Å. The alloy uses one fixed substitutional arrangement. Each calculation minimizes the energy at 0 K while the atoms and three box lengths relax at zero target normal stress. The box angles remain fixed.

### Checking the output

Look for VOLUME_0K (Å³/atom) and ENERGY_0K (eV/atom) near the end of log.lammps. Check the minimization stopping criterion, residual stresses and maximum force. Each run writes relaxed_0K.data and relaxed_0K.dump in its own directory. Rerunning replaces those files.

Earlier bulk calculations gave volumes near 15.9 Å³/atom for W and 16.1 Å³/atom for the alloy. These are approximate checks. The relaxation constraints and Y arrangement can affect the final values. The two examples illustrate model use and do not establish finite-temperature equilibrium or a composition trend.

## Scope

The model was developed for W-rich systems. The study examined grain boundary segregation and early neck formation in W-3 at.% Y. Validate predictions independently for other compositions, irradiation cascades or highly disordered states.

## File integrity

Download SHA256SUMS alongside the model and run the following command from this directory on Linux.

    sha256sum -c SHA256SUMS
