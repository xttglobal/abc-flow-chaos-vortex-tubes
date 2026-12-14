/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState43
import ABCFlow.Leg6Data.Q0TangentState42
import ABCFlow.Leg6Trace.Q0Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(13790289389687 : ℚ) / 1152921504606846976, (7383914634741 : ℚ) / 576460752303423488⟩, ⟨(-23829715106487 : ℚ) / 1152921504606846976, (-718045531063 : ℚ) / 36028797018963968⟩, ⟨(107947179091 : ℚ) / 18014398509481984, (1098544685831 : ℚ) / 144115188075855872⟩], ![⟨(161413248461593 : ℚ) / 1152921504606846976, (176244085703827 : ℚ) / 1152921504606846976⟩, ⟨(177786810512621 : ℚ) / 1152921504606846976, (241458722202579 : ℚ) / 1152921504606846976⟩, ⟨(290058213334741 : ℚ) / 576460752303423488, (623516273719985 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg6Trace.Q0.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
