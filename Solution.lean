module

public import KleinGordonFormal.Core.KleinGordon014EvolutionConvergence
public import Mathlib.Analysis.Calculus.Taylor
public import Mathlib.Analysis.SpecialFunctions.Exp

/-! # Finite-horizon convergence of the C19 Klein–Gordon scheme

A standalone statement of the fixed-lattice, long-wave consistency estimate.
All constants, geometry, and hypotheses are explicit. The spatial derivative
defect is a hypothesis; this is not a claim of convergence for arbitrary
fixed-wavelength continuum data under a spatial-mesh refinement.
-/

@[expose] public section
namespace PalomarC19KG
noncomputable section

abbrev Site := ℤ × ℤ × ℤ
abbrev Wave := ℝ → ℝ → ℝ → ℝ → ℝ
abbrev Bond := Site × ℕ

/-- Positive representatives of reciprocal face (weight 2) and edge (weight 1) bonds. -/
def bonds : List Bond :=
  [((1,0,0),2), ((0,1,0),2), ((0,0,1),2),
   ((1,1,0),1), ((1,-1,0),1), ((1,0,1),1), ((1,0,-1),1),
   ((0,1,1),1), ((0,1,-1),1)]

/-- The reverse bond has the same weight. -/
def reverse (b : Bond) : Bond := ((-b.1.1,-b.1.2.1,-b.1.2.2),b.2)

/-- All eighteen directed bonds, both directions. -/
def directed : List Bond := bonds ++ bonds.map reverse

/-- Shift an integer lattice site along the supplied bond. -/
def shift (x : Site) (b : Bond) : Site :=
  (x.1+b.1.1, x.2.1+b.1.2.1, x.2.2+b.1.2.2)

/-- Sample the continuum wave at an integer site. -/
def sample (f : Wave) (t : ℝ) (x : Site) : ℝ :=
  f t (x.1 : ℝ) (x.2.1 : ℝ) (x.2.2 : ℝ)

/-- Restrict the continuum wave to one spatial bond line. -/
def bondLine (f : Wave) (t : ℝ) (x : Site) (b : Bond) : ℝ → ℝ :=
  fun s => f t ((x.1 : ℝ)+s*(b.1.1 : ℝ))
    ((x.2.1 : ℝ)+s*(b.1.2.1 : ℝ)) ((x.2.2 : ℝ)+s*(b.1.2.2 : ℝ))

/-- Cartesian spatial Laplacian at a lattice site. -/
def laplacian (f : Wave) (t : ℝ) (x : Site) : ℝ :=
  deriv (deriv (fun a => f t a (x.2.1 : ℝ) (x.2.2 : ℝ))) (x.1 : ℝ) +
  deriv (deriv (fun a => f t (x.1 : ℝ) a (x.2.2 : ℝ))) (x.2.1 : ℝ) +
  deriv (deriv (fun a => f t (x.1 : ℝ) (x.2.1 : ℝ) a)) (x.2.2 : ℝ)

/-- The reference solves the standard scalar KG equation at lattice sites. -/
def solvesKG (f : Wave) : Prop :=
  ∀ t x, deriv (deriv (fun s => sample f s x)) t -
    12 * laplacian f t x + 361 * sample f t x = 0

/-- Weighted directional Hessian sum agrees with the Cartesian Laplacian. -/
def isotropic (f : Wave) : Prop :=
  ∀ t x, 2 * (bonds.map fun b =>
    (b.2 : ℝ) * iteratedDeriv 2 (bondLine f t x b) 0).sum =
    12 * laplacian f t x

/-- Radius-19 scalar transverse tangent force in native coordinate units. -/
def force (u : Site → ℝ) (x : Site) : ℝ :=
  -361 * u x + 2 * (directed.map fun b =>
    (b.2 : ℝ) * (u (shift x b) - u x)).sum

/-- Centered scalar time update. -/
def next (h : ℝ) (p q : Site → ℝ) (x : Site) : ℝ :=
  2 * q x - p x + h^2 * force q x

/-- Continuum wave sampled at time layers j*h. -/
def layers (h : ℝ) (f : Wave) (j : ℕ) (x : Site) : ℝ :=
  sample f ((j : ℝ) * h) x

/-- Uniform bound on layer j+1 position error and backward velocity error. -/
def phaseError (h : ℝ) (p q : ℕ → Site → ℝ) (j : ℕ) (E : ℝ) : Prop :=
  (∀ x, |p (j+1) x - q (j+1) x| ≤ E) ∧
  (∀ x, |(p (j+1) x - p j x)/h - (q (j+1) x - q j x)/h| ≤ E)

/-- Explicit finite-horizon estimate for the radius-19 C19 scalar recurrence. -/
theorem finite_horizon_KG_convergence
    (h E0 Mt Ms T : ℝ) (n : ℕ) (f : Wave) (u : ℕ → Site → ℝ)
    (hpos : 0 < h) (hmax : h ≤ 1)
    (hE0 : 0 ≤ E0) (hMt : 0 ≤ Mt) (hMs : 0 ≤ Ms)
    (horizon : (n : ℝ) * h ≤ T)
    (hKG : solvesKG f) (hiso : isotropic f)
    (htsmooth : ∀ x, ContDiff ℝ 4 (fun t => sample f t x))
    (htfourth : ∀ x s, |iteratedDeriv 4 (fun t => sample f t x) s| ≤ Mt)
    (hssmooth : ∀ t x b, b ∈ bonds → ContDiff ℝ 4 (bondLine f t x b))
    (hsfourth : ∀ t x b, b ∈ bonds → ∀ s,
      |iteratedDeriv 4 (bondLine f t x b) s| ≤ Ms)
    (hu : ∀ j x, u (j+2) x = next h (u j) (u (j+1)) x)
    (hinitial : phaseError h (layers h f) u 0 E0) :
    phaseError h (layers h f) u n
      (Real.exp (458 * T) * (E0 + T * (Mt * h^2 / 12 + 2 * Ms))) := by
  -- Reuse the accepted owner-repository theorem (Stage 13).
  have hKG' : ∀ t x, KleinGordonFormal.kgOperator KleinGordonFormal.speedSq
      (KleinGordonFormal.square KleinGordonFormal.chi0) f t
      (KleinGordonFormal.sitePoint x).1 (KleinGordonFormal.sitePoint x).2.1
      (KleinGordonFormal.sitePoint x).2.2 = 0 := by
    intro t x
    have hh := hKG t x
    norm_num [solvesKG, sample, laplacian, KleinGordonFormal.kgOperator,
      KleinGordonFormal.second, KleinGordonFormal.laplacian,
      KleinGordonFormal.sitePoint, KleinGordonFormal.square, KleinGordonFormal.chi0,
      KleinGordonFormal.c19_speed_squared] at hh ⊢
    exact hh
  have hiso' : KleinGordonFormal.C19IsotropicWave f := by
    intro t x
    rw [KleinGordonFormal.c19_speed_squared]
    exact hiso t x
  have hssmooth' : ∀ t x b, b ∈ KleinGordonFormal.positiveBonds →
      ContDiff ℝ 4 (KleinGordonFormal.bondLine f t x b) := by
    intro t x b hb
    have hm := List.mem_map_of_mem (f := fun b : KleinGordonFormal.Bond => (b.offset,b.weight)) hb
    change (b.offset,b.weight) ∈ bonds at hm
    exact hssmooth t x (b.offset,b.weight) hm
  have hsfourth' : ∀ t x b, b ∈ KleinGordonFormal.positiveBonds → ∀ s,
      |iteratedDeriv 4 (KleinGordonFormal.bondLine f t x b) s| ≤ Ms := by
    intro t x b hb s
    have hm := List.mem_map_of_mem (f := fun b : KleinGordonFormal.Bond => (b.offset,b.weight)) hb
    change (b.offset,b.weight) ∈ bonds at hm
    exact hsfourth t x (b.offset,b.weight) hm s
  have hu' : ∀ j x, u (j+2) x = KleinGordonFormal.scalarNext KleinGordonFormal.chi0 h
      (u j) (u (j+1)) x := by
    intro j x
    have hj := hu j x
    norm_num [next, force, directed, bonds, reverse, shift, KleinGordonFormal.scalarNext,
      KleinGordonFormal.scalarForce, KleinGordonFormal.square, KleinGordonFormal.chi0,
      KleinGordonFormal.directedBonds, KleinGordonFormal.positiveBonds,
      KleinGordonFormal.Bond.reverse, KleinGordonFormal.shift] at hj ⊢
    exact hj
  have hi' : KleinGordonFormal.PhaseErrorBound
      (KleinGordonFormal.phaseFromLayers h (KleinGordonFormal.sampledTrajectory h f) 0)
      (KleinGordonFormal.phaseFromLayers h u 0) E0 := hinitial
  have hb := KleinGordonFormal.smooth_standard_KG_general_convergence
    h E0 Mt Ms T n f u hpos hmax hE0 hMt hMs horizon hKG' hiso'
    htsmooth htfourth hssmooth' hsfourth' hu' hi'
  rw [KleinGordonFormal.force_lipschitz_value] at hb
  norm_num at hb
  exact hb

end
end PalomarC19KG
