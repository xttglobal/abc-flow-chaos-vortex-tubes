/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState44
import ABCFlow.Leg2Data.Q1TangentState43
import ABCFlow.Leg2Trace.Q1Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(14016504874571 : ℚ) / 288230376151711744, (32789827467787 : ℚ) / 576460752303423488⟩, ⟨(-10610413189153 : ℚ) / 288230376151711744, (-35185051875545 : ℚ) / 1152921504606846976⟩, ⟨(19251731948019 : ℚ) / 576460752303423488, (5658992942453 : ℚ) / 144115188075855872⟩], ![⟨(301453371024765 : ℚ) / 1152921504606846976, (89503252309069 : ℚ) / 288230376151711744⟩, ⟨(-429208353173143 : ℚ) / 576460752303423488, (-209155436825813 : ℚ) / 288230376151711744⟩, ⟨(-377429109094229 : ℚ) / 1152921504606846976, (-154429099492897 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg2Trace.Q1.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
