/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState31
import ABCFlow.Leg6Data.Q3TangentState30
import ABCFlow.Leg6Trace.Q3Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(3714376613127 : ℚ) / 1152921504606846976, (6705420188127 : ℚ) / 1152921504606846976⟩, ⟨(-21323378696419 : ℚ) / 576460752303423488, (-21059546052903 : ℚ) / 576460752303423488⟩, ⟨(-19570434154557 : ℚ) / 1152921504606846976, (-9413608562819 : ℚ) / 576460752303423488⟩], ![⟨(-275723382857213 : ℚ) / 1152921504606846976, (-122023662051271 : ℚ) / 576460752303423488⟩, ⟨(1118366862973579 : ℚ) / 1152921504606846976, (285854567437737 : ℚ) / 288230376151711744⟩, ⟨(335752007034459 : ℚ) / 288230376151711744, (684038521013903 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg6Trace.Q3.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
