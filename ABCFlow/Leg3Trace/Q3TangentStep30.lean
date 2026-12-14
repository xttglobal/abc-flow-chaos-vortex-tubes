/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState31
import ABCFlow.Leg3Data.Q3TangentState30
import ABCFlow.Leg3Trace.Q3Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(7779057274807 : ℚ) / 1152921504606846976, (8914794026019 : ℚ) / 1152921504606846976⟩, ⟨(-2874703749931 : ℚ) / 1152921504606846976, (-2271475759131 : ℚ) / 1152921504606846976⟩, ⟨(3111267896331 : ℚ) / 576460752303423488, (6950662484235 : ℚ) / 1152921504606846976⟩], ![⟨(3028485360147 : ℚ) / 288230376151711744, (10640746369901 : ℚ) / 576460752303423488⟩, ⟨(-762180366396115 : ℚ) / 1152921504606846976, (-372764776521769 : ℚ) / 576460752303423488⟩, ⟨(-691353679529509 : ℚ) / 1152921504606846976, (-170212835694335 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg3Trace.Q3.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
