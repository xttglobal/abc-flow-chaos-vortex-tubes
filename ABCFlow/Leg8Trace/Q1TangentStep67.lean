/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState68
import ABCFlow.Leg8Data.Q1TangentState67
import ABCFlow.Leg8Trace.Q1Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(244832448630777 : ℚ) / 576460752303423488, (275732840240015 : ℚ) / 576460752303423488⟩, ⟨(-132757562477895 : ℚ) / 288230376151711744, (-29562017115127 : ℚ) / 72057594037927936⟩, ⟨(289410162405631 : ℚ) / 1152921504606846976, (356753778428617 : ℚ) / 1152921504606846976⟩], ![⟨(9304969718657 : ℚ) / 4503599627370496, (2732803164355993 : ℚ) / 1152921504606846976⟩, ⟨(-2996683766496819 : ℚ) / 1152921504606846976, (-1325244946112675 : ℚ) / 576460752303423488⟩, ⟨(1845988563009601 : ℚ) / 1152921504606846976, (2182741957972553 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg8Trace.Q1.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
