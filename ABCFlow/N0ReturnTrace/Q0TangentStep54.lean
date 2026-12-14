/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState55
import ABCFlow.N0ReturnData.Q0TangentState54
import ABCFlow.N0ReturnTrace.Q0Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(335955015297417 : ℚ) / 1152921504606846976, (387990882032067 : ℚ) / 1152921504606846976⟩, ⟨(-323574883480697 : ℚ) / 1152921504606846976, (-34369341883455 : ℚ) / 144115188075855872⟩, ⟨(253092064651653 : ℚ) / 1152921504606846976, (294513696546569 : ℚ) / 1152921504606846976⟩], ![⟨(1819628479898707 : ℚ) / 1152921504606846976, (2112828190910181 : ℚ) / 1152921504606846976⟩, ⟨(-2211305477879887 : ℚ) / 1152921504606846976, (-486472904161369 : ℚ) / 288230376151711744⟩, ⟨(1184104075079495 : ℚ) / 1152921504606846976, (730673934508531 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.N0ReturnTrace.Q0.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
