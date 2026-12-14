/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState112
import ABCFlow.Leg2Data.Q0TangentState111
import ABCFlow.Leg2Trace.Q0Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(8019825785223 : ℚ) / 288230376151711744, (6156878970593 : ℚ) / 144115188075855872⟩, ⟨(-128181853163775 : ℚ) / 576460752303423488, (-53504501658267 : ℚ) / 288230376151711744⟩, ⟨(-162828501644733 : ℚ) / 576460752303423488, (-291731587994301 : ℚ) / 1152921504606846976⟩], ![⟨(58599243108747 : ℚ) / 288230376151711744, (37875454107485 : ℚ) / 144115188075855872⟩, ⟨(-491320070173479 : ℚ) / 576460752303423488, (-402431648288477 : ℚ) / 576460752303423488⟩, ⟨(-627878790549489 : ℚ) / 576460752303423488, (-1128592732927619 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg2Trace.Q0.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
