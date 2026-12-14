/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState20
import ABCFlow.Leg6Data.Q0TangentState19
import ABCFlow.Leg6Trace.Q0Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(-17760815229675 : ℚ) / 1152921504606846976, (-17299746007811 : ℚ) / 1152921504606846976⟩, ⟨(-25117796209803 : ℚ) / 1152921504606846976, (-11771530777585 : ℚ) / 576460752303423488⟩, ⟨(-3783143837269 : ℚ) / 1152921504606846976, (-652280435795 : ℚ) / 288230376151711744⟩], ![⟨(-186731458338207 : ℚ) / 1152921504606846976, (-166790015085163 : ℚ) / 1152921504606846976⟩, ⟨(181411705434959 : ℚ) / 576460752303423488, (51846313802691 : ℚ) / 144115188075855872⟩, ⟨(244946994021059 : ℚ) / 576460752303423488, (556668429993713 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg6Trace.Q0.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
