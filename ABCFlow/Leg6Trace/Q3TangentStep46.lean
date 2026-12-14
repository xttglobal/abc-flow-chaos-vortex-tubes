/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState47
import ABCFlow.Leg6Data.Q3TangentState46
import ABCFlow.Leg6Trace.Q3Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(7450019087349 : ℚ) / 1152921504606846976, (2359708210015 : ℚ) / 288230376151711744⟩, ⟨(-6171755890025 : ℚ) / 288230376151711744, (-23703989627213 : ℚ) / 1152921504606846976⟩, ⟨(7000856781437 : ℚ) / 576460752303423488, (7960564111865 : ℚ) / 576460752303423488⟩], ![⟨(79072379736371 : ℚ) / 576460752303423488, (84701364445397 : ℚ) / 576460752303423488⟩, ⟨(-3531091802233 : ℚ) / 288230376151711744, (4091005255969 : ℚ) / 144115188075855872⟩, ⟨(495266191025875 : ℚ) / 1152921504606846976, (513771568608293 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg6Trace.Q3.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
