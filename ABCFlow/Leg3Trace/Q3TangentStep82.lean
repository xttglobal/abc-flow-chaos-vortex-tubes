/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState83
import ABCFlow.Leg3Data.Q3TangentState82
import ABCFlow.Leg3Trace.Q3Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(22210187352867 : ℚ) / 288230376151711744, (50356220457277 : ℚ) / 576460752303423488⟩, ⟨(-130452678345595 : ℚ) / 576460752303423488, (-117971001561899 : ℚ) / 576460752303423488⟩, ⟨(-147214378146743 : ℚ) / 576460752303423488, (-260218681902357 : ℚ) / 1152921504606846976⟩], ![⟨(299373998867065 : ℚ) / 1152921504606846976, (180687567523593 : ℚ) / 576460752303423488⟩, ⟨(-299658146723125 : ℚ) / 288230376151711744, (-17308426252167 : ℚ) / 18014398509481984⟩, ⟨(-1025049382331397 : ℚ) / 1152921504606846976, (-433907182899487 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg3Trace.Q3.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
