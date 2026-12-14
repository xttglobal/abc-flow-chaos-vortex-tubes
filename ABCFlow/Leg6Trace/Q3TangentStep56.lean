/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState57
import ABCFlow.Leg6Data.Q3TangentState56
import ABCFlow.Leg6Trace.Q3Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(-41989814635517 : ℚ) / 1152921504606846976, (-33187422103851 : ℚ) / 1152921504606846976⟩, ⟨(-72203145852495 : ℚ) / 1152921504606846976, (-31483511362749 : ℚ) / 576460752303423488⟩, ⟨(6362236392111 : ℚ) / 144115188075855872, (58348037297171 : ℚ) / 1152921504606846976⟩], ![⟨(-294603377843741 : ℚ) / 1152921504606846976, (-52359177356727 : ℚ) / 288230376151711744⟩, ⟨(-670120393833697 : ℚ) / 1152921504606846976, (-283720996923413 : ℚ) / 576460752303423488⟩, ⟨(164954223627391 : ℚ) / 288230376151711744, (718934694176881 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg6Trace.Q3.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
