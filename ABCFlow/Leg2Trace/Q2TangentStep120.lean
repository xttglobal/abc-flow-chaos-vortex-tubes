/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState121
import ABCFlow.Leg2Data.Q2TangentState120
import ABCFlow.Leg2Trace.Q2Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(52301009428585 : ℚ) / 288230376151711744, (248949054808091 : ℚ) / 1152921504606846976⟩, ⟨(57828217025315 : ℚ) / 1152921504606846976, (105789921799943 : ℚ) / 1152921504606846976⟩, ⟨(-42107361109185 : ℚ) / 144115188075855872, (-75564306300193 : ℚ) / 288230376151711744⟩], ![⟨(495941434378601 : ℚ) / 576460752303423488, (1188982592976631 : ℚ) / 1152921504606846976⟩, ⟨(189763319147625 : ℚ) / 576460752303423488, (304712978952759 : ℚ) / 576460752303423488⟩, ⟨(-770906415947221 : ℚ) / 576460752303423488, (-1348003128198111 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg2Trace.Q2.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
