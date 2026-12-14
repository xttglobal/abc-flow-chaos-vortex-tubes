/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState14
import ABCFlow.Leg4Data.Q3TangentState13
import ABCFlow.Leg4Trace.Q3Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(646497972491 : ℚ) / 1152921504606846976, (204242922739 : ℚ) / 288230376151711744⟩, ⟨(-749428351333 : ℚ) / 1152921504606846976, (-155770349681 : ℚ) / 288230376151711744⟩, ⟨(1250558704161 : ℚ) / 1152921504606846976, (1326226262731 : ℚ) / 1152921504606846976⟩], ![⟨(-188124707303931 : ℚ) / 1152921504606846976, (-164787289120813 : ℚ) / 1152921504606846976⟩, ⟨(-175315125461157 : ℚ) / 576460752303423488, (-323639460270657 : ℚ) / 1152921504606846976⟩, ⟨(-317250797826919 : ℚ) / 1152921504606846976, (-18060451035925 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg4Trace.Q3.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
