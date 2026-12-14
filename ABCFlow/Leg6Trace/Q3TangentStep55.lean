/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState56
import ABCFlow.Leg6Data.Q3TangentState55
import ABCFlow.Leg6Trace.Q3Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(-4151138450917 : ℚ) / 144115188075855872, (-25549907678855 : ℚ) / 1152921504606846976⟩, ⟨(-62987842683839 : ℚ) / 1152921504606846976, (-27500522580331 : ℚ) / 576460752303423488⟩, ⟨(22195775825621 : ℚ) / 576460752303423488, (50923359527915 : ℚ) / 1152921504606846976⟩], ![⟨(-52594459641539 : ℚ) / 288230376151711744, (-136457622647365 : ℚ) / 1152921504606846976⟩, ⟨(-284228577675107 : ℚ) / 576460752303423488, (-477156075869257 : ℚ) / 1152921504606846976⟩, ⟨(305521853819327 : ℚ) / 576460752303423488, (330336414568837 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg6Trace.Q3.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
