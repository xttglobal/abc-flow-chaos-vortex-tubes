/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState72
import ABCFlow.Leg6Data.Q1TangentState71
import ABCFlow.Leg6Trace.Q1Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(-89320267686061 : ℚ) / 1152921504606846976, (-77922532197757 : ℚ) / 1152921504606846976⟩, ⟨(-115122188931497 : ℚ) / 1152921504606846976, (-51864686746981 : ℚ) / 576460752303423488⟩, ⟨(23739592449847 : ℚ) / 576460752303423488, (3834470920717 : ℚ) / 72057594037927936⟩], ![⟨(-387068630266107 : ℚ) / 576460752303423488, (-667496768019793 : ℚ) / 1152921504606846976⟩, ⟨(-308520517805833 : ℚ) / 288230376151711744, (-1133406696912183 : ℚ) / 1152921504606846976⟩, ⟨(377544387907089 : ℚ) / 1152921504606846976, (528077727914711 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg6Trace.Q1.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
