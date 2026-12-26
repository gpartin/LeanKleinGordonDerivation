module

import KleinGordonFormal

open Filter
open scoped Topology

namespace KleinGordonFormal

example (ms : List ComplexModeSpec) (t x y z : ℝ) :
    Complex.I * deriv (fun a => schrodingerWaveSum ms a x y z) t +
      (6 / 19 : ℝ) * complexLaplacian (schrodingerWaveSum ms) t x y z = 0 :=
  finite_schrodinger_waves_solve_native_equation ms t x y z

example (ms : List ComplexModeSpec) (t x y z : ℝ) :
    Tendsto (fun h => scaledEnvelopeWaveSum h ms t x y z) (𝓝[≠] 0)
      (𝓝 (schrodingerWaveSum ms t x y z)) :=
  scaled_envelope_wave_sum_limit ms t x y z

#print axioms finite_schrodinger_waves_solve_operator
#print axioms finite_schrodinger_waves_solve_native_equation
#print axioms scaled_envelope_wave_sum_limit

end KleinGordonFormal
