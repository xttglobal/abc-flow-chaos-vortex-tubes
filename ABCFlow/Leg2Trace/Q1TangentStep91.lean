/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState92
import ABCFlow.Leg2Data.Q1TangentState91
import ABCFlow.Leg2Trace.Q1Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-3700030126009 : ℚ) / 36028797018963968, (-42380055727811 : ℚ) / 576460752303423488⟩, ⟨(-843125384981311 : ℚ) / 1152921504606846976, (-751660212591115 : ℚ) / 1152921504606846976⟩, ⟨(-218777026879957 : ℚ) / 288230376151711744, (-24588767429103 : ℚ) / 36028797018963968⟩], ![⟨(-246180892703175 : ℚ) / 576460752303423488, (-374105032662931 : ℚ) / 1152921504606846976⟩, ⟨(-821642301137135 : ℚ) / 288230376151711744, (-2925527830701631 : ℚ) / 1152921504606846976⟩, ⟨(-3239536473672155 : ℚ) / 1152921504606846976, (-1440198475083965 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg2Trace.Q1.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
