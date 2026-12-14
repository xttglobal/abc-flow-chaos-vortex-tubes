/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState33
import ABCFlow.N0ReturnData.Q2TangentState32
import ABCFlow.N0ReturnTrace.Q2Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(5905164946203 : ℚ) / 576460752303423488, (849199538609 : ℚ) / 72057594037927936⟩, ⟨(-2597791560149 : ℚ) / 576460752303423488, (-4162861975123 : ℚ) / 1152921504606846976⟩, ⟨(8989471543925 : ℚ) / 1152921504606846976, (10113651425625 : ℚ) / 1152921504606846976⟩], ![⟨(15979703310571 : ℚ) / 576460752303423488, (21620160154139 : ℚ) / 576460752303423488⟩, ⟨(-783353561617379 : ℚ) / 1152921504606846976, (-771190709296503 : ℚ) / 1152921504606846976⟩, ⟨(-172845394036499 : ℚ) / 288230376151711744, (-344254377304713 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.N0ReturnTrace.Q2.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
