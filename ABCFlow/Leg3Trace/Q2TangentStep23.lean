/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState24
import ABCFlow.Leg3Data.Q2TangentState23
import ABCFlow.Leg3Trace.Q2Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(3155056720543 : ℚ) / 1152921504606846976, (893867754195 : ℚ) / 288230376151711744⟩, ⟨(-492702500549 : ℚ) / 1152921504606846976, (-391757342109 : ℚ) / 1152921504606846976⟩, ⟨(1530883195415 : ℚ) / 576460752303423488, (3373883509955 : ℚ) / 1152921504606846976⟩], ![⟨(-44054879340623 : ℚ) / 1152921504606846976, (-8764203825087 : ℚ) / 288230376151711744⟩, ⟨(-621633866222299 : ℚ) / 1152921504606846976, (-297312728396773 : ℚ) / 576460752303423488⟩, ⟨(-581707297710931 : ℚ) / 1152921504606846976, (-69537766794879 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg3Trace.Q2.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
