/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState104
import ABCFlow.Leg3Data.Q1TangentState103
import ABCFlow.Leg3Trace.Q1Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-8451257490283 : ℚ) / 72057594037927936, (-54159349057829 : ℚ) / 576460752303423488⟩, ⟨(-711780089559251 : ℚ) / 1152921504606846976, (-623462997723175 : ℚ) / 1152921504606846976⟩, ⟨(-768478429771133 : ℚ) / 1152921504606846976, (-678119689020717 : ℚ) / 1152921504606846976⟩], ![⟨(-442453371732191 : ℚ) / 1152921504606846976, (-324902257784595 : ℚ) / 1152921504606846976⟩, ⟨(-726265982387233 : ℚ) / 288230376151711744, (-1266833133277733 : ℚ) / 576460752303423488⟩, ⟨(-3037648354649135 : ℚ) / 1152921504606846976, (-332993870235503 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg3Trace.Q1.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
