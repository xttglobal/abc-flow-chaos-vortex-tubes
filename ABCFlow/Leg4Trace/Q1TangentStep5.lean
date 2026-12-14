/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState6
import ABCFlow.Leg4Data.Q1TangentState5
import ABCFlow.Leg4Trace.Q1Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-252328765861 : ℚ) / 576460752303423488, (-414641136461 : ℚ) / 1152921504606846976⟩, ⟨(-1634344304091 : ℚ) / 1152921504606846976, (-1590713989987 : ℚ) / 1152921504606846976⟩, ⟨(801876837681 : ℚ) / 1152921504606846976, (14481407545 : ℚ) / 18014398509481984⟩], ![⟨(-91164240387685 : ℚ) / 288230376151711744, (-175568887572381 : ℚ) / 576460752303423488⟩, ⟨(-50082013428371 : ℚ) / 576460752303423488, (-3348768135465 : ℚ) / 72057594037927936⟩, ⟨(-96291768668729 : ℚ) / 1152921504606846976, (-37263480987895 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg4Trace.Q1.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
