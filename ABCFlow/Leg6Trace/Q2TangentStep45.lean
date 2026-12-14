/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState46
import ABCFlow.Leg6Data.Q2TangentState45
import ABCFlow.Leg6Trace.Q2Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(4718920421491 : ℚ) / 576460752303423488, (11142729821939 : ℚ) / 1152921504606846976⟩, ⟨(-11854672680897 : ℚ) / 576460752303423488, (-23141750348697 : ℚ) / 1152921504606846976⟩, ⟨(12204589766201 : ℚ) / 1152921504606846976, (7002089419211 : ℚ) / 576460752303423488⟩], ![⟨(169324953586355 : ℚ) / 1152921504606846976, (87883294553095 : ℚ) / 576460752303423488⟩, ⟨(30859490121653 : ℚ) / 1152921504606846976, (40067026669979 : ℚ) / 576460752303423488⟩, ⟨(254148556234699 : ℚ) / 576460752303423488, (133099186928583 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg6Trace.Q2.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
