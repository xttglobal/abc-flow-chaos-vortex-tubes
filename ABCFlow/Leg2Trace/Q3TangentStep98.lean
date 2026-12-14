/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState99
import ABCFlow.Leg2Data.Q3TangentState98
import ABCFlow.Leg2Trace.Q3Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-117569958694509 : ℚ) / 576460752303423488, (-225570536526213 : ℚ) / 1152921504606846976⟩, ⟨(-1108650249701453 : ℚ) / 1152921504606846976, (-527478385518971 : ℚ) / 576460752303423488⟩, ⟨(-1160233771446377 : ℚ) / 1152921504606846976, (-278058553312283 : ℚ) / 288230376151711744⟩], ![⟨(-852913481530287 : ℚ) / 1152921504606846976, (-795679810562109 : ℚ) / 1152921504606846976⟩, ⟨(-539594315152827 : ℚ) / 144115188075855872, (-1021659749942465 : ℚ) / 288230376151711744⟩, ⟨(-2194801258956415 : ℚ) / 576460752303423488, (-4185769837274181 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg2Trace.Q3.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
