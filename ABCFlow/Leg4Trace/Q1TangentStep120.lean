/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState121
import ABCFlow.Leg4Data.Q1TangentState120
import ABCFlow.Leg4Trace.Q1Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(181057931051819 : ℚ) / 1152921504606846976, (27030534529313 : ℚ) / 144115188075855872⟩, ⟨(-595361892853 : ℚ) / 144115188075855872, (42073587363861 : ℚ) / 1152921504606846976⟩, ⟨(-41290202365465 : ℚ) / 144115188075855872, (-305182898051827 : ℚ) / 1152921504606846976⟩], ![⟨(375458701368581 : ℚ) / 576460752303423488, (905196567416105 : ℚ) / 1152921504606846976⟩, ⟨(78027053049219 : ℚ) / 1152921504606846976, (272920463277333 : ℚ) / 1152921504606846976⟩, ⟨(-1291927942212655 : ℚ) / 1152921504606846976, (-578998537192543 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg4Trace.Q1.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
