module

import KleinGordonFormal.Core.KleinGordon013SmoothConsistency

namespace KleinGordonFormal

example (xx yy zz xy xz yz : ℝ) :
    2 * (positiveBonds.map fun b => (b.weight : ℝ) *
      bondHessianQuadratic b xx yy zz xy xz yz).sum =
      speedSq * (xx + yy + zz) :=
  c19_hessian_isotropy xx yy zz xy xz yz

example (f : Wave)
    (smooth : ∀ t, ContDiff ℝ 2
      (fun p : WaveVector => f t p.1 p.2.1 p.2.2)) :
    C19IsotropicWave f :=
  c19_isotropicWave_of_contDiff f smooth

#print axioms centered_second_error
#print axioms c19_hessian_isotropy
#print axioms c19_hessian_compatible_of_contDiff
#print axioms c19_isotropicWave_of_contDiff
#print axioms scalarForce_directional_error
#print axioms smooth_standard_KG_general_convergence

end KleinGordonFormal
