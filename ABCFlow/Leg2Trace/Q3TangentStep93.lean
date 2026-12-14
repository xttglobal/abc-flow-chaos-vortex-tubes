/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState94
import ABCFlow.Leg2Data.Q3TangentState93
import ABCFlow.Leg2Trace.Q3Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-90670028270133 : ℚ) / 576460752303423488, (-73884815129441 : ℚ) / 576460752303423488⟩, ⟨(-1014930126066229 : ℚ) / 1152921504606846976, (-922982450715213 : ℚ) / 1152921504606846976⟩, ⟨(-130659163098019 : ℚ) / 144115188075855872, (-238714049134599 : ℚ) / 288230376151711744⟩], ![⟨(-177723530828639 : ℚ) / 288230376151711744, (-74012426410353 : ℚ) / 144115188075855872⟩, ⟨(-991277585101043 : ℚ) / 288230376151711744, (-898853937011087 : ℚ) / 288230376151711744⟩, ⟨(-3930123589876943 : ℚ) / 1152921504606846976, (-1778406505994093 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg2Trace.Q3.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
