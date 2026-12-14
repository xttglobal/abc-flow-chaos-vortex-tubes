/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import M0ProjectedEventBounds
import ABCFlow.ConeGraphTransform

/-! Concrete original whole-M0 derivative hull.  The retained rational
choices are proposals; the four inclusion proofs are the kernel boundary. -/

set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 4000000
namespace ABCFlow.M0CertifiedCone

def positionTilt : Fin 3 → ℚ :=
  ![247473347019/274877906944, -808419463903/1099511627776, 1]
def rowTilt : Fin 2 → ℚ :=
  ![-47050736609302029/549755813888, -8819351590624175/1099511627776]
def terminal : Fin 2 → RationalVector :=
  ![![12287235584059473/1099511627776, -4319430059225827/34359738368,
      -139158470338187509/1099511627776],
    ![-796999437666139/1099511627776, 8375403957034355/1099511627776,
      -19152034354866245/1099511627776]]

def hull : ConeHullCertificate.Box :=
  ⟨⟨301992442025/68719476736, 2493061377055/549755813888⟩,
   ⟨2994553217/274877906944, 115089203587/137438953472⟩,
   ⟨-331889065759/1099511627776, -153380656911/549755813888⟩,
   ⟨13036815669/549755813888, 43635586405/274877906944⟩⟩

theorem a_included :
    (M0ProjectedEventBounds.entry 12 positionTilt rowTilt terminal 0 0).Included hull.a := by
  decide +kernel
theorem b_included :
    (M0ProjectedEventBounds.entry 12 positionTilt rowTilt terminal 0 1).Included hull.b := by
  decide +kernel
theorem c_included :
    (M0ProjectedEventBounds.entry 12 positionTilt rowTilt terminal 1 0).Included hull.c := by
  decide +kernel
theorem d_included :
    (M0ProjectedEventBounds.entry 12 positionTilt rowTilt terminal 1 1).Included hull.d := by
  decide +kernel

theorem algebra : ConeHullCertificate.Check hull (1/10) ∧ ConeGraphTransform.Box.Check hull := by
  unfold ConeGraphTransform.Box.Check
  decide +kernel

theorem actual_derivative_encloses :
    ConeSecants.Encloses M0QuadraticWindow.legWindow.mapDerivative HSet.square hull := by
  intro u hu
  have h := M0ProjectedEventBounds.actual_derivative_encloses 12 positionTilt rowTilt terminal u hu
  exact ⟨RationalInterval.mem_of_included a_included h.1,
    RationalInterval.mem_of_included b_included h.2.1,
    RationalInterval.mem_of_included c_included h.2.2.1,
    RationalInterval.mem_of_included d_included h.2.2.2⟩

theorem actual_secant_cone (u v : HSet.square) :
    ((1/10 : ℚ) : ℝ) * ConeUniqueness.energy ((v : Plane) - u) ≤
      ConeUniqueness.quadratic (M0QuadraticWindow.legWindow.map v -
        M0QuadraticWindow.legWindow.map u) - ConeUniqueness.quadratic ((v : Plane) - u) :=
  ConeSecants.event_secant_cone M0QuadraticWindow.legWindow hull (1/10)
    algebra.1 actual_derivative_encloses u v

end ABCFlow.M0CertifiedCone
