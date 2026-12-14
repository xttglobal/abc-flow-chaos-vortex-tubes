/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState99
import ABCFlow.Leg2Data.Q2TangentState98
import ABCFlow.Leg2Trace.Q2Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-14681262276769 : ℚ) / 72057594037927936, (-225264914248945 : ℚ) / 1152921504606846976⟩, ⟨(-1107307903065061 : ℚ) / 1152921504606846976, (-526721839240289 : ℚ) / 576460752303423488⟩, ⟨(-1158905375905483 : ℚ) / 1152921504606846976, (-555358082487861 : ℚ) / 576460752303423488⟩], ![⟨(-848271640427339 : ℚ) / 1152921504606846976, (-395490690572845 : ℚ) / 576460752303423488⟩, ⟨(-4294462736514939 : ℚ) / 1152921504606846976, (-1016147319581381 : ℚ) / 288230376151711744⟩, ⟨(-4366749974470069 : ℚ) / 1152921504606846976, (-4162997242591497 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg2Trace.Q2.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
