units metal
atom_style atomic
boundary p p p
variable model string ../../W-Y-DNNP.pb
read_data initial.data
pair_style deepmd ${model}
pair_coeff * *
neighbor 2.0 bin
neigh_modify delay 0 every 1 check yes
thermo 100
thermo_style custom step temp pe press pxx pyy pzz pxy pxz pyz vol lx ly lz fmax
thermo_modify flush yes
min_style cg
fix relax all box/relax aniso 0.0 vmax 0.001
minimize 1e-10 1e-6 10000 100000
unfix relax
run 0
write_data relaxed_0K.data
write_dump all custom relaxed_0K.dump id type x y z modify sort id
variable vatom equal vol/count(all)
variable eatom equal pe/count(all)
print "VOLUME_0K ${vatom} ENERGY_0K ${eatom}"
