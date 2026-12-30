* ICS55
.subckt ics55_vref vdd g vin en out
Xbias_ref bn bn g g nmod3p3_lp w=4u l=4u nf=1 mr=1
Xbias_out0 tail bn g g nmod3p3_lp w=4u l=4u nf=1 mr=1
Xbias_out1 tail bn g g nmod3p3_lp w=4u l=4u nf=1 mr=1
XRbias_0 vdd bias_1 g re_ppo_sab_3t w=0.6u l=70u mr=1 flag_cc=1
XRbias_1 bias_1 bias_2 g re_ppo_sab_3t w=0.6u l=70u mr=1 flag_cc=1
XRbias_2 bias_2 bias_3 g re_ppo_sab_3t w=0.6u l=70u mr=1 flag_cc=1
XRbias_3 bias_3 bn g re_ppo_sab_3t w=0.6u l=70u mr=1 flag_cc=1
Xdp0_p diode out tail g nmod3p3_lp w=10u l=4u nf=1 mr=1
Xdp0_n gate vin tail g nmod3p3_lp w=10u l=4u nf=1 mr=1
Xpm0_ref diode diode vdd vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xpm0_out0 gate diode vdd vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xdp1_p diode out tail g nmod3p3_lp w=10u l=4u nf=1 mr=1
Xdp1_n gate vin tail g nmod3p3_lp w=10u l=4u nf=1 mr=1
Xpm1_ref diode diode vdd vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xpm1_out0 gate diode vdd vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xpassout0 out gate vdd vdd pmod3p3_lp w=10u l=1u nf=1 mr=1
Xpassout1 out gate vdd vdd pmod3p3_lp w=10u l=1u nf=1 mr=1
Xoff gate en vdd vdd pmod3p3_lp w=6u l=1u nf=1 mr=1
XRzero_0 miller out g re_ppo_sab_3t w=0.6u l=11u mr=1 flag_cc=1
Xcomp0 gate miller g mom_3t lf=30u nf=80 bm=1 tm=3 mr=1 shielding=0
Xcomp1 gate miller g mom_3t lf=30u nf=80 bm=1 tm=3 mr=1 shielding=0
Xcomp2 gate miller g mom_3t lf=30u nf=80 bm=1 tm=3 mr=1 shielding=0
Xcomp3 gate miller g mom_3t lf=30u nf=80 bm=1 tm=3 mr=1 shielding=0
Xcomp4 gate miller g mom_3t lf=30u nf=80 bm=1 tm=3 mr=1 shielding=0
Xcomp5 gate miller g mom_3t lf=30u nf=80 bm=1 tm=3 mr=1 shielding=0
Xcomp6 gate miller g mom_3t lf=30u nf=80 bm=1 tm=3 mr=1 shielding=0
Xcomp7 gate miller g mom_3t lf=30u nf=80 bm=1 tm=3 mr=1 shielding=0
Xsink0 out bn g g nmod3p3_lp w=4u l=4u nf=1 mr=1
Xsink1 out bn g g nmod3p3_lp w=4u l=4u nf=1 mr=1
Xsink2 out bn g g nmod3p3_lp w=4u l=4u nf=1 mr=1
Xsink3 out bn g g nmod3p3_lp w=4u l=4u nf=1 mr=1
Xsink4 out bn g g nmod3p3_lp w=4u l=4u nf=1 mr=1
.ends ics55_vref
