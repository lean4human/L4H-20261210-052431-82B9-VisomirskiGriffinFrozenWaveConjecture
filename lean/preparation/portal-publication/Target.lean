import Mathlib

open scoped BigOperators Topology
open Set Filter MeasureTheory

noncomputable def VisomirskiGriffinFrozenWave.biasedMatrix (n : ℕ) (a : ℝ) :
    Matrix (Fin (2 * n)) (Fin (2 * n)) ℝ :=
  fun i j =>
    let step : Fin (2 * n) := ⟨1 % (2 * n), Nat.mod_lt _ (by
      have := i.isLt
      omega)⟩
    if j = i - step then 1 + a else if j = i + step then -1 else 0

noncomputable def VisomirskiGriffinFrozenWave.reaction
    (n : ℕ) (a : ℝ) (z : Fin (2 * n) → ℝ) (i : Fin (2 * n)) : ℝ :=
  let Az := (VisomirskiGriffinFrozenWave.biasedMatrix n a).mulVec z
  z i * (Az i - dotProduct z Az)

noncomputable def VisomirskiGriffinFrozenWave.initialData
    (n : ℕ) (i : Fin (2 * n)) (x : ℝ) : ℝ :=
  if i.val % 2 = 0 then (1 + Real.sin x) / (2 * (n : ℝ))
  else (1 - Real.sin x) / (2 * (n : ℝ))

def VisomirskiGriffinFrozenWave.IsSimplex (n : ℕ) (z : Fin (2 * n) → ℝ) : Prop :=
  (∀ i, 0 ≤ z i) ∧ (∑ i, z i) = 1

structure VisomirskiGriffinFrozenWave.ClassicalSolution
    (n : ℕ) (a D : ℝ) (u : Fin (2 * n) → ℝ → ℝ → ℝ) : Prop where
  continuous : ∀ i, ContinuousOn (fun z : ℝ × ℝ => u i z.1 z.2) (Ici 0 ×ˢ univ)
  periodic : ∀ i t, 0 ≤ t → Function.Periodic (u i t) (2 * Real.pi)
  time_deriv : ∀ i t x, 0 < t →
    HasDerivAt (fun s => u i s x) (deriv (fun s => u i s x) t) t
  space_deriv : ∀ i t x, 0 < t → HasDerivAt (u i t) (deriv (u i t) x) x
  space_deriv2 : ∀ i t x, 0 < t →
    HasDerivAt (deriv (u i t)) (deriv (deriv (u i t)) x) x
  continuous_dt : ∀ i,
    ContinuousOn (fun z : ℝ × ℝ => deriv (fun s => u i s z.2) z.1) (Ioi 0 ×ˢ univ)
  continuous_dx : ∀ i,
    ContinuousOn (fun z : ℝ × ℝ => deriv (u i z.1) z.2) (Ioi 0 ×ˢ univ)
  continuous_dxx : ∀ i,
    ContinuousOn (fun z : ℝ × ℝ => deriv (deriv (u i z.1)) z.2) (Ioi 0 ×ˢ univ)
  equation : ∀ i t x, 0 < t →
    deriv (fun s => u i s x) t =
      VisomirskiGriffinFrozenWave.reaction n a (fun j => u j t x) i + D * deriv (deriv (u i t)) x
  initial : ∀ i x, u i 0 x = VisomirskiGriffinFrozenWave.initialData n i x
  simplex : ∀ t x, 0 ≤ t → VisomirskiGriffinFrozenWave.IsSimplex n (fun i => u i t x)

noncomputable def VisomirskiGriffinFrozenWave.distanceSq (f g : ℝ → ℝ) : ℝ :=
  ∫ x in -Real.pi..Real.pi, (f x - g x) ^ 2

structure VisomirskiGriffinFrozenWave.FrozenWaveLimit
    (n : ℕ) (a D : ℝ) (u : Fin (2 * n) → ℝ → ℝ → ℝ)
    (v : Fin (2 * n) → ℝ → ℝ) : Prop where
  regular : ∀ i, ContDiff ℝ 2 (v i)
  periodic : ∀ i, Function.Periodic (v i) (2 * Real.pi)
  simplex : ∀ x, VisomirskiGriffinFrozenWave.IsSimplex n (fun i => v i x)
  stationary : ∀ i x,
    VisomirskiGriffinFrozenWave.reaction n a (fun j => v j x) i + D * deriv (deriv (v i)) x = 0
  variesInSpace : ∃ i x y, v i x ≠ v i y
  converges : ∀ i,
    Tendsto (fun t => VisomirskiGriffinFrozenWave.distanceSq (u i t) (v i)) atTop (𝓝 0)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∃ (u : Fin (2 * n) → ℝ → ℝ → ℝ) (v : Fin (2 * n) → ℝ → ℝ),
      VisomirskiGriffinFrozenWave.ClassicalSolution n (-(1 : ℝ) / 2) (1 / 100) u ∧
      VisomirskiGriffinFrozenWave.FrozenWaveLimit n (-(1 : ℝ) / 2) (1 / 100) u v
