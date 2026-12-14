/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState82
import ABCFlow.Leg4Data.Q0TangentState81
import ABCFlow.Leg4Trace.Q0Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(123705821872001 : ℚ) / 1152921504606846976, (16891342988417 : ℚ) / 144115188075855872⟩, ⟨(-232066456175969 : ℚ) / 1152921504606846976, (-108636415879581 : ℚ) / 576460752303423488⟩, ⟨(-119993428724591 : ℚ) / 576460752303423488, (-207112705845133 : ℚ) / 1152921504606846976⟩], ![⟨(400706532261953 : ℚ) / 1152921504606846976, (116470053596251 : ℚ) / 288230376151711744⟩, ⟨(-962670998758257 : ℚ) / 1152921504606846976, (-929480906477827 : ℚ) / 1152921504606846976⟩, ⟨(-632875350646565 : ℚ) / 1152921504606846976, (-497673445833943 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg4Trace.Q0.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
