-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.FluidDynamics.ReactionDiffusion.VisomirskiGriffinFrozenWaveRefutation

open D5.S3.FluidDynamics.ReactionDiffusion.VisomirskiGriffinFrozenWaveRefutation (equilibrium result)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply result
  intro n hn
  obtain ⟨u, v, hu, hv⟩ := h n hn
  refine ⟨u, v, ?_, ?_⟩
  · exact ⟨hu.continuous, hu.periodic, hu.time_deriv, hu.space_deriv,
      hu.space_deriv2, hu.continuous_dt, hu.continuous_dx, hu.continuous_dxx,
      hu.equation, hu.initial⟩
  · refine ⟨fun i => (hv.regular i).continuous, hv.periodic, ?_, ?_⟩
    · obtain ⟨i, x, y, hxy⟩ := hv.variesInSpace
      by_cases hx : v i x = equilibrium n
      · exact ⟨i, y, fun hy => hxy (hx.trans hy.symm)⟩
      · exact ⟨i, x, hx⟩
    · exact hv.converges
