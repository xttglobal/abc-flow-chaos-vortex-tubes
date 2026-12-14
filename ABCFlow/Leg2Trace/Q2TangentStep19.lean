/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState20
import ABCFlow.Leg2Data.Q2TangentState19
import ABCFlow.Leg2Trace.Q2Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(512040397869 : ℚ) / 288230376151711744, (2329418681969 : ℚ) / 1152921504606846976⟩, ⟨(-333616812807 : ℚ) / 1152921504606846976, (-292944304271 : ℚ) / 1152921504606846976⟩, ⟨(2260455335379 : ℚ) / 1152921504606846976, (619340588345 : ℚ) / 288230376151711744⟩], ![⟨(-21256489977369 : ℚ) / 288230376151711744, (-18016724344601 : ℚ) / 288230376151711744⟩, ⟨(-256893002717517 : ℚ) / 576460752303423488, (-121510925099833 : ℚ) / 288230376151711744⟩, ⟨(-239704165908557 : ℚ) / 576460752303423488, (-226092310600415 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg2Trace.Q2.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
