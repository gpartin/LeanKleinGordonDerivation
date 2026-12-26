module

import KleinGordonFormal

namespace KleinGordonFormal

example : V405KleinGordonSchrodingerCertificate :=
  v405_yields_klein_gordon_and_schrodinger

example (ms : List ModeSpec) (t x y z : ℝ) :
    kgOperator 12 361 (waveSum ms) t x y z = 0 := by
  have h := v405_yields_klein_gordon_and_schrodinger.kleinGordon.operatorLimit
    ms t x y z
  norm_num [c19_speed_squared, square, chi0] at h
  exact h

example (ms : List ComplexModeSpec) (t x y z : ℝ) :
    Complex.I * deriv (fun a => schrodingerWaveSum ms a x y z) t +
      (6 / 19 : ℝ) * complexLaplacian (schrodingerWaveSum ms) t x y z = 0 :=
  v405_yields_klein_gordon_and_schrodinger.nativeSchrodingerEquation ms t x y z

#print axioms v405_yields_klein_gordon_and_schrodinger
#print axioms derived_waves_solve_KG
#print axioms finite_schrodinger_waves_solve_native_equation

end KleinGordonFormal
