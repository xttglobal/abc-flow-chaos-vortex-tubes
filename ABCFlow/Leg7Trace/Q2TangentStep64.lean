/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState65
import ABCFlow.Leg7Data.Q2TangentState64
import ABCFlow.Leg7Trace.Q2Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(747704576369209 : ℚ) / 1152921504606846976, (781499422917463 : ℚ) / 1152921504606846976⟩, ⟨(-91755901013881 : ℚ) / 144115188075855872, (-354431288330301 : ℚ) / 576460752303423488⟩, ⟨(276870263889169 : ℚ) / 576460752303423488, (590553106579271 : ℚ) / 1152921504606846976⟩], ![⟨(1979775914970829 : ℚ) / 576460752303423488, (4173140655091215 : ℚ) / 1152921504606846976⟩, ⟨(-4373139433281961 : ℚ) / 1152921504606846976, (-2098258293029289 : ℚ) / 576460752303423488⟩, ⟨(3266467148897421 : ℚ) / 1152921504606846976, (859048608573481 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg7Trace.Q2.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
