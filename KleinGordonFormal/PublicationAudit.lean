module

import KleinGordonFormal

namespace KleinGordonFormal

example : V405KleinGordonSchrodingerCertificate :=
  v405_yields_klein_gordon_and_schrodinger

example (ms : List ModeSpec) (t x y z : ℝ) :
    kgOperator 12 361 (waveSum ms) t x y z = 0 := by
  have h := v405_yields_klein_gordon.operatorLimit ms t x y z
  norm_num [c19_speed_squared, square, chi0] at h
  exact h

example (ms : List ComplexModeSpec) (t x y z : ℝ) :
    Complex.I * deriv (fun a => schrodingerWaveSum ms a x y z) t +
      (6 / 19 : ℝ) * complexLaplacian (schrodingerWaveSum ms) t x y z = 0 :=
  finite_schrodinger_waves_solve_native_equation ms t x y z

#print axioms v405_yields_klein_gordon_and_schrodinger
#print axioms derived_waves_solve_KG
#print axioms finite_schrodinger_waves_solve_native_equation
#print axioms scaled_envelope_wave_sum_limit
#print axioms c19_hessian_compatible_of_contDiff
#print axioms c19_isotropicWave_of_contDiff
#print axioms smooth_standard_KG_general_convergence
#print axioms smooth_standard_KG_native_evolution_bound
#print axioms smooth_standard_KG_family_converges

end KleinGordonFormal
