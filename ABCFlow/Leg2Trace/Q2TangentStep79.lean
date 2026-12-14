/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState80
import ABCFlow.Leg2Data.Q2TangentState79
import ABCFlow.Leg2Trace.Q2Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(984851651557 : ℚ) / 9007199254740992, (138183607116529 : ℚ) / 1152921504606846976⟩, ⟨(-53985829584567 : ℚ) / 288230376151711744, (-204314297855599 : ℚ) / 1152921504606846976⟩, ⟨(-209886758131 : ℚ) / 1125899906842624, (-91882121361557 : ℚ) / 576460752303423488⟩], ![⟨(459402762822059 : ℚ) / 1152921504606846976, (535024576122161 : ℚ) / 1152921504606846976⟩, ⟨(-128171187036733 : ℚ) / 144115188075855872, (-7829318480185 : ℚ) / 9007199254740992⟩, ⟨(-613117018374977 : ℚ) / 1152921504606846976, (-468065803670827 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg2Trace.Q2.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
