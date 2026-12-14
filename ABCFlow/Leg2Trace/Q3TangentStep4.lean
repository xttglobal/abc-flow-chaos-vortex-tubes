/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState5
import ABCFlow.Leg2Data.Q3TangentState4
import ABCFlow.Leg2Trace.Q3Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-322899730213 : ℚ) / 576460752303423488, (-572026748577 : ℚ) / 1152921504606846976⟩, ⟨(-471852574779 : ℚ) / 288230376151711744, (-926613080797 : ℚ) / 576460752303423488⟩, ⟨(24242269595 : ℚ) / 36028797018963968, (474589317009 : ℚ) / 576460752303423488⟩], ![⟨(-186793074042383 : ℚ) / 576460752303423488, (-182483373436441 : ℚ) / 576460752303423488⟩, ⟨(-28712067012717 : ℚ) / 576460752303423488, (-9186121580397 : ℚ) / 1152921504606846976⟩, ⟨(-1155671910929 : ℚ) / 18014398509481984, (-27604267023403 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg2Trace.Q3.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
