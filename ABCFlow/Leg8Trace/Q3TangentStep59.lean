/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState60
import ABCFlow.Leg8Data.Q3TangentState59
import ABCFlow.Leg8Trace.Q3Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(646318349427355 : ℚ) / 1152921504606846976, (353430620648057 : ℚ) / 576460752303423488⟩, ⟨(-39948309717129 : ℚ) / 72057594037927936, (-288320043750863 : ℚ) / 576460752303423488⟩, ⟨(498332818329709 : ℚ) / 1152921504606846976, (17074319251319 : ℚ) / 36028797018963968⟩], ![⟨(836992324380759 : ℚ) / 288230376151711744, (3673037774038967 : ℚ) / 1152921504606846976⟩, ⟨(-1877972072390635 : ℚ) / 576460752303423488, (-856062878280563 : ℚ) / 288230376151711744⟩, ⟨(2633121455239301 : ℚ) / 1152921504606846976, (2943216129928663 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg8Trace.Q3.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
