/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState9
import ABCFlow.Leg2Data.Q2TangentState8
import ABCFlow.Leg2Trace.Q2Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-186159323929 : ℚ) / 1152921504606846976, (-5876938347 : ℚ) / 576460752303423488⟩, ⟨(-100359648859 : ℚ) / 72057594037927936, (-182069997457 : ℚ) / 144115188075855872⟩, ⟨(1176157320251 : ℚ) / 1152921504606846976, (617099919263 : ℚ) / 576460752303423488⟩], ![⟨(-77851730282679 : ℚ) / 288230376151711744, (-286258449493765 : ℚ) / 1152921504606846976⟩, ⟨(-211949261529325 : ℚ) / 1152921504606846976, (-21903451424061 : ℚ) / 144115188075855872⟩, ⟨(-43573928902879 : ℚ) / 288230376151711744, (-73061564538881 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg2Trace.Q2.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
