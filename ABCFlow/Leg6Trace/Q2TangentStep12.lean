/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState13
import ABCFlow.Leg6Data.Q2TangentState12
import ABCFlow.Leg6Trace.Q2Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(-16729767377693 : ℚ) / 1152921504606846976, (-16193537836867 : ℚ) / 1152921504606846976⟩, ⟨(-1972422739123 : ℚ) / 144115188075855872, (-7318324054177 : ℚ) / 576460752303423488⟩, ⟨(977173021639 : ℚ) / 1152921504606846976, (1198428039317 : ℚ) / 1152921504606846976⟩], ![⟨(-9316815859185 : ℚ) / 144115188075855872, (-15873365512977 : ℚ) / 288230376151711744⟩, ⟨(81905217888317 : ℚ) / 576460752303423488, (179885803881559 : ℚ) / 1152921504606846976⟩, ⟨(198571422173509 : ℚ) / 1152921504606846976, (226336607489711 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg6Trace.Q2.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
