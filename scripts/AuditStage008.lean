module

import KleinGordonFormal

open Filter
open scoped Topology

namespace KleinGordonFormal

example (k : WaveVector) :
    v405RestEnvelopeFrequency k =
      schrodingerEnergyFromQ (modeKineticSq k) +
        schrodingerRemainderFromQ (modeKineticSq k) :=
  v405_rest_envelope_exact k

example (k : WaveVector) :
    Tendsto (fun h => scaledEnvelopeFrequency h k) (𝓝[≠] 0)
      (𝓝 (schrodingerSymbol k)) :=
  scaled_envelope_tends_to_schrodinger k

example : speedSq / (2 * chi0) = 6 / 19 :=
  schrodinger_coefficient_native

#print axioms v405_rest_envelope_exact
#print axioms v405_rest_envelope_error
#print axioms scaled_envelope_tends_to_schrodinger

end KleinGordonFormal
