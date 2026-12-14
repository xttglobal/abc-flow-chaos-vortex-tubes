/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState4
import ABCFlow.Leg2Data.Q0TangentState3
import ABCFlow.Leg2Trace.Q0Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-694485280065 : ℚ) / 1152921504606846976, (-645481997301 : ℚ) / 1152921504606846976⟩, ⟨(-1891142378723 : ℚ) / 1152921504606846976, (-1825109626883 : ℚ) / 1152921504606846976⟩, ⟨(303683982359 : ℚ) / 576460752303423488, (804064714087 : ℚ) / 1152921504606846976⟩], ![⟨(-94417454695811 : ℚ) / 288230376151711744, (-186782534861131 : ℚ) / 576460752303423488⟩, ⟨(-663042622173 : ℚ) / 72057594037927936, (9511370338605 : ℚ) / 288230376151711744⟩, ⟨(-55179681329193 : ℚ) / 1152921504606846976, (-4891033464031 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg2Trace.Q0.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
