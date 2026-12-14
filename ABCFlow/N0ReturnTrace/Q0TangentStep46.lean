/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState47
import ABCFlow.N0ReturnData.Q0TangentState46
import ABCFlow.N0ReturnTrace.Q0Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(96528611358669 : ℚ) / 1152921504606846976, (28287603493053 : ℚ) / 288230376151711744⟩, ⟨(-39729967171301 : ℚ) / 576460752303423488, (-66052285372675 : ℚ) / 1152921504606846976⟩, ⟨(67588812599435 : ℚ) / 1152921504606846976, (19981397290729 : ℚ) / 288230376151711744⟩], ![⟨(249593672904241 : ℚ) / 576460752303423488, (591405515798033 : ℚ) / 1152921504606846976⟩, ⟨(-978265880325329 : ℚ) / 1152921504606846976, (-924822650377625 : ℚ) / 1152921504606846976⟩, ⟨(-71515528241293 : ℚ) / 576460752303423488, (-41871023240649 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.N0ReturnTrace.Q0.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
