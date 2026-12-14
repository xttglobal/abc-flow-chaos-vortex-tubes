/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState43
import ABCFlow.Leg4Data.Q3TangentState42
import ABCFlow.Leg4Trace.Q3Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(42085464665177 : ℚ) / 1152921504606846976, (49184270616683 : ℚ) / 1152921504606846976⟩, ⟨(-15396020333377 : ℚ) / 576460752303423488, (-796941274749 : ℚ) / 36028797018963968⟩, ⟨(902944629693 : ℚ) / 36028797018963968, (8474296499077 : ℚ) / 288230376151711744⟩], ![⟨(101873881377203 : ℚ) / 576460752303423488, (121498586269343 : ℚ) / 576460752303423488⟩, ⟨(-795915963115147 : ℚ) / 1152921504606846976, (-787969010948655 : ℚ) / 1152921504606846976⟩, ⟨(-59342449087593 : ℚ) / 144115188075855872, (-52672237391671 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg4Trace.Q3.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
