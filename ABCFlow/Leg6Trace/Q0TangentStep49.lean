/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState50
import ABCFlow.Leg6Data.Q0TangentState49
import ABCFlow.Leg6Trace.Q0Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(-300424151829 : ℚ) / 576460752303423488, (2502793654889 : ℚ) / 1152921504606846976⟩, ⟨(-3824661069697 : ℚ) / 144115188075855872, (-3508608768507 : ℚ) / 144115188075855872⟩, ⟨(20358035665779 : ℚ) / 1152921504606846976, (11519381881963 : ℚ) / 576460752303423488⟩], ![⟨(96186951443765 : ℚ) / 1152921504606846976, (122556954676647 : ℚ) / 1152921504606846976⟩, ⟨(-76417902923301 : ℚ) / 576460752303423488, (-103883339442157 : ℚ) / 1152921504606846976⟩, ⟨(487842471532257 : ℚ) / 1152921504606846976, (491222413684447 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg6Trace.Q0.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
