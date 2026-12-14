/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlockFiveSevenData
import ABCFlow.ScaledHigherFastSteps
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetStepFive

theorem h00_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Second.Gate D integerh00 velocitiesh00 n := by
  decide +kernel

theorem h01_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Second.Gate D integerh01 velocitiesh01 n := by
  decide +kernel

theorem h11_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Second.Gate D integerh11 velocitiesh11 n := by
  decide +kernel

theorem k000_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk000 velocitiesk000 n := by
  decide +kernel

theorem k001_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk001 velocitiesk001 n := by
  decide +kernel

theorem k011_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk011 velocitiesk011 n := by
  decide +kernel

theorem k111_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk111 velocitiesk111 n := by
  decide +kernel

private theorem second_cached_of_fin
    (a : ScaledHigherFastSteps.Second.Tables)
    (v : ScaledHigherFastSteps.Second.Velocities)
    (h : ∀ n : Fin 11, ScaledHigherFastSteps.Second.Gate D a v n) :
    ScaledHigherVelocityCache.Second.validBool 11 D a v = true := by
  apply (ScaledHigherVelocityCache.Second.validBool_iff _ _ _ _).mpr
  apply ScaledHigherFastSteps.Second.cached_valid_of_gates
  intro n hn
  exact h ⟨n, Finset.mem_range.mp hn⟩

private theorem third_cached_of_fin
    (a : ScaledHigherFastSteps.Third.Tables)
    (v : ScaledHigherFastSteps.Third.Velocities)
    (h : ∀ n : Fin 11, ScaledHigherFastSteps.Third.Gate D a v n) :
    ScaledHigherVelocityCache.Third.validBool 11 D a v = true := by
  apply (ScaledHigherVelocityCache.Third.validBool_iff _ _ _ _).mpr
  apply ScaledHigherFastSteps.Third.cached_valid_of_gates
  intro n hn
  exact h ⟨n, Finset.mem_range.mp hn⟩

theorem h00_cached_bool :
    ScaledHigherVelocityCache.Second.validBool 11 D
      integerh00 velocitiesh00 = true :=
  second_cached_of_fin _ _ h00_fast_gates

theorem h01_cached_bool :
    ScaledHigherVelocityCache.Second.validBool 11 D
      integerh01 velocitiesh01 = true :=
  second_cached_of_fin _ _ h01_fast_gates

theorem h11_cached_bool :
    ScaledHigherVelocityCache.Second.validBool 11 D
      integerh11 velocitiesh11 = true :=
  second_cached_of_fin _ _ h11_fast_gates

theorem k000_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk000 velocitiesk000 = true :=
  third_cached_of_fin _ _ k000_fast_gates

theorem k001_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk001 velocitiesk001 = true :=
  third_cached_of_fin _ _ k001_fast_gates

theorem k011_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk011 velocitiesk011 = true :=
  third_cached_of_fin _ _ k011_fast_gates

theorem k111_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk111 velocitiesk111 = true :=
  third_cached_of_fin _ _ k111_fast_gates

end ABCFlow.KAMCoreIIJetStepFive















namespace ABCFlow.KAMCoreIIJetStepSix

theorem h00_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Second.Gate D integerh00 velocitiesh00 n := by
  decide +kernel

theorem h01_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Second.Gate D integerh01 velocitiesh01 n := by
  decide +kernel

theorem h11_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Second.Gate D integerh11 velocitiesh11 n := by
  decide +kernel

theorem k000_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk000 velocitiesk000 n := by
  decide +kernel

theorem k001_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk001 velocitiesk001 n := by
  decide +kernel

theorem k011_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk011 velocitiesk011 n := by
  decide +kernel

theorem k111_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk111 velocitiesk111 n := by
  decide +kernel

private theorem second_cached_of_fin
    (a : ScaledHigherFastSteps.Second.Tables)
    (v : ScaledHigherFastSteps.Second.Velocities)
    (h : ∀ n : Fin 11, ScaledHigherFastSteps.Second.Gate D a v n) :
    ScaledHigherVelocityCache.Second.validBool 11 D a v = true := by
  apply (ScaledHigherVelocityCache.Second.validBool_iff _ _ _ _).mpr
  apply ScaledHigherFastSteps.Second.cached_valid_of_gates
  intro n hn
  exact h ⟨n, Finset.mem_range.mp hn⟩

private theorem third_cached_of_fin
    (a : ScaledHigherFastSteps.Third.Tables)
    (v : ScaledHigherFastSteps.Third.Velocities)
    (h : ∀ n : Fin 11, ScaledHigherFastSteps.Third.Gate D a v n) :
    ScaledHigherVelocityCache.Third.validBool 11 D a v = true := by
  apply (ScaledHigherVelocityCache.Third.validBool_iff _ _ _ _).mpr
  apply ScaledHigherFastSteps.Third.cached_valid_of_gates
  intro n hn
  exact h ⟨n, Finset.mem_range.mp hn⟩

theorem h00_cached_bool :
    ScaledHigherVelocityCache.Second.validBool 11 D
      integerh00 velocitiesh00 = true :=
  second_cached_of_fin _ _ h00_fast_gates

theorem h01_cached_bool :
    ScaledHigherVelocityCache.Second.validBool 11 D
      integerh01 velocitiesh01 = true :=
  second_cached_of_fin _ _ h01_fast_gates

theorem h11_cached_bool :
    ScaledHigherVelocityCache.Second.validBool 11 D
      integerh11 velocitiesh11 = true :=
  second_cached_of_fin _ _ h11_fast_gates

theorem k000_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk000 velocitiesk000 = true :=
  third_cached_of_fin _ _ k000_fast_gates

theorem k001_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk001 velocitiesk001 = true :=
  third_cached_of_fin _ _ k001_fast_gates

theorem k011_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk011 velocitiesk011 = true :=
  third_cached_of_fin _ _ k011_fast_gates

theorem k111_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk111 velocitiesk111 = true :=
  third_cached_of_fin _ _ k111_fast_gates

end ABCFlow.KAMCoreIIJetStepSix















namespace ABCFlow.KAMCoreIIJetStepSeven

theorem h00_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Second.Gate D integerh00 velocitiesh00 n := by
  decide +kernel

theorem h01_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Second.Gate D integerh01 velocitiesh01 n := by
  decide +kernel

theorem h11_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Second.Gate D integerh11 velocitiesh11 n := by
  decide +kernel

theorem k000_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk000 velocitiesk000 n := by
  decide +kernel

theorem k001_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk001 velocitiesk001 n := by
  decide +kernel

theorem k011_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk011 velocitiesk011 n := by
  decide +kernel

theorem k111_fast_gates : ∀ n : Fin 11,
    ScaledHigherFastSteps.Third.Gate D integerk111 velocitiesk111 n := by
  decide +kernel

private theorem second_cached_of_fin
    (a : ScaledHigherFastSteps.Second.Tables)
    (v : ScaledHigherFastSteps.Second.Velocities)
    (h : ∀ n : Fin 11, ScaledHigherFastSteps.Second.Gate D a v n) :
    ScaledHigherVelocityCache.Second.validBool 11 D a v = true := by
  apply (ScaledHigherVelocityCache.Second.validBool_iff _ _ _ _).mpr
  apply ScaledHigherFastSteps.Second.cached_valid_of_gates
  intro n hn
  exact h ⟨n, Finset.mem_range.mp hn⟩

private theorem third_cached_of_fin
    (a : ScaledHigherFastSteps.Third.Tables)
    (v : ScaledHigherFastSteps.Third.Velocities)
    (h : ∀ n : Fin 11, ScaledHigherFastSteps.Third.Gate D a v n) :
    ScaledHigherVelocityCache.Third.validBool 11 D a v = true := by
  apply (ScaledHigherVelocityCache.Third.validBool_iff _ _ _ _).mpr
  apply ScaledHigherFastSteps.Third.cached_valid_of_gates
  intro n hn
  exact h ⟨n, Finset.mem_range.mp hn⟩

theorem h00_cached_bool :
    ScaledHigherVelocityCache.Second.validBool 11 D
      integerh00 velocitiesh00 = true :=
  second_cached_of_fin _ _ h00_fast_gates

theorem h01_cached_bool :
    ScaledHigherVelocityCache.Second.validBool 11 D
      integerh01 velocitiesh01 = true :=
  second_cached_of_fin _ _ h01_fast_gates

theorem h11_cached_bool :
    ScaledHigherVelocityCache.Second.validBool 11 D
      integerh11 velocitiesh11 = true :=
  second_cached_of_fin _ _ h11_fast_gates

theorem k000_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk000 velocitiesk000 = true :=
  third_cached_of_fin _ _ k000_fast_gates

theorem k001_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk001 velocitiesk001 = true :=
  third_cached_of_fin _ _ k001_fast_gates

theorem k011_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk011 velocitiesk011 = true :=
  third_cached_of_fin _ _ k011_fast_gates

theorem k111_cached_bool :
    ScaledHigherVelocityCache.Third.validBool 11 D
      integerk111 velocitiesk111 = true :=
  third_cached_of_fin _ _ k111_fast_gates

end ABCFlow.KAMCoreIIJetStepSeven














