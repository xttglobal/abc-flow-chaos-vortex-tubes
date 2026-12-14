/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState52
import ABCFlow.Leg4Data.Q0TangentState51
import ABCFlow.Leg4Trace.Q0Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(43750226476009 : ℚ) / 288230376151711744, (205135719889441 : ℚ) / 1152921504606846976⟩, ⟨(-40103123850077 : ℚ) / 288230376151711744, (-16757091363997 : ℚ) / 144115188075855872⟩, ⟨(64740346846643 : ℚ) / 576460752303423488, (153347080750933 : ℚ) / 1152921504606846976⟩], ![⟨(229675441804347 : ℚ) / 288230376151711744, (1085444308840729 : ℚ) / 1152921504606846976⟩, ⟨(-1309525115941945 : ℚ) / 1152921504606846976, (-294887945525015 : ℚ) / 288230376151711744⟩, ⟨(352018658977533 : ℚ) / 1152921504606846976, (260001219994779 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg4Trace.Q0.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
