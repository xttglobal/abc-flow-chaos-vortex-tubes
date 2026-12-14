/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState19
import ABCFlow.Leg2Data.Q2TangentState18
import ABCFlow.Leg2Trace.Q2Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(448292661265 : ℚ) / 288230376151711744, (2048459908077 : ℚ) / 1152921504606846976⟩, ⟨(-46540700807 : ℚ) / 144115188075855872, (-155528823653 : ℚ) / 576460752303423488⟩, ⟨(517036622447 : ℚ) / 288230376151711744, (1130433114375 : ℚ) / 576460752303423488⟩], ![⟨(-49017421386893 : ℚ) / 576460752303423488, (-41818108059945 : ℚ) / 576460752303423488⟩, ⟨(-486178328133801 : ℚ) / 1152921504606846976, (-229276436065511 : ℚ) / 576460752303423488⟩, ⟨(-452494236720735 : ℚ) / 1152921504606846976, (-106292111208121 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg2Trace.Q2.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
