/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState66
import ABCFlow.N0ReturnData.Q3TangentState65
import ABCFlow.N0ReturnTrace.Q3Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(560139244030217 : ℚ) / 1152921504606846976, (76871489773815 : ℚ) / 144115188075855872⟩, ⟨(-587172615217607 : ℚ) / 1152921504606846976, (-268750344587887 : ℚ) / 576460752303423488⟩, ⟨(191550777064373 : ℚ) / 576460752303423488, (440774141626921 : ℚ) / 1152921504606846976⟩], ![⟨(2992691956070659 : ℚ) / 1152921504606846976, (1663870904648927 : ℚ) / 576460752303423488⟩, ⟨(-891875589114459 : ℚ) / 288230376151711744, (-1623933403585927 : ℚ) / 576460752303423488⟩, ⟨(1216064609569035 : ℚ) / 576460752303423488, (2735466162885515 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.N0ReturnTrace.Q3.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
