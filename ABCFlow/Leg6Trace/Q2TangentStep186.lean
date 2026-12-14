/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState187
import ABCFlow.Leg6Data.Q2TangentState186
import ABCFlow.Leg6Trace.Q2Step186

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step186 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step186
  inputBox := box186
  outputBox := box187
  tubeBox := ![![⟨(-784013130792889 : ℚ) / 1152921504606846976, (-641423352527145 : ℚ) / 1152921504606846976⟩, ⟨(-72070801656047 : ℚ) / 144115188075855872, (-219176147644583 : ℚ) / 576460752303423488⟩, ⟨(740725883881213 : ℚ) / 1152921504606846976, (884908377047745 : ℚ) / 1152921504606846976⟩], ![⟨(254092670808627 : ℚ) / 144115188075855872, (2571981346672037 : ℚ) / 1152921504606846976⟩, ⟨(1482801577491435 : ℚ) / 1152921504606846976, (999186440960935 : ℚ) / 576460752303423488⟩, ⟨(-178266802908559 : ℚ) / 72057594037927936, (-2275493934176097 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step186_accepted : step186.check = true := by
  apply step186.check_of_parts ABCFlow.Leg6Trace.Q2.step186_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
