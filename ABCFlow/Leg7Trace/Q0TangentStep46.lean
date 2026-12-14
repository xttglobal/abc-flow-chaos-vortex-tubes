/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState47
import ABCFlow.Leg7Data.Q0TangentState46
import ABCFlow.Leg7Trace.Q0Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(92010271794175 : ℚ) / 1152921504606846976, (6737176415745 : ℚ) / 72057594037927936⟩, ⟨(-73816300704695 : ℚ) / 1152921504606846976, (-30673429405871 : ℚ) / 576460752303423488⟩, ⟨(63574429543639 : ℚ) / 1152921504606846976, (75114677392229 : ℚ) / 1152921504606846976⟩], ![⟨(230244571863737 : ℚ) / 576460752303423488, (2131991141055 : ℚ) / 4503599627370496⟩, ⟨(-253831197371211 : ℚ) / 288230376151711744, (-971247890694891 : ℚ) / 1152921504606846976⟩, ⟨(-65819159794059 : ℚ) / 288230376151711744, (-83388073818015 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg7Trace.Q0.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
