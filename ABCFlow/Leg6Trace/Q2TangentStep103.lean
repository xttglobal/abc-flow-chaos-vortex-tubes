/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState104
import ABCFlow.Leg6Data.Q2TangentState103
import ABCFlow.Leg6Trace.Q2Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-22763079159071 : ℚ) / 288230376151711744, (-77952044086231 : ℚ) / 1152921504606846976⟩, ⟨(-4324136446249 : ℚ) / 576460752303423488, (3076704922841 : ℚ) / 1152921504606846976⟩, ⟨(-111821366814799 : ℚ) / 1152921504606846976, (-52528569113667 : ℚ) / 576460752303423488⟩], ![⟨(77307959362017 : ℚ) / 288230376151711744, (91864947540287 : ℚ) / 288230376151711744⟩, ⟨(-1113146498819067 : ℚ) / 1152921504606846976, (-1095819590925085 : ℚ) / 1152921504606846976⟩, ⟨(-324136377892205 : ℚ) / 576460752303423488, (-569969814216873 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg6Trace.Q2.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
