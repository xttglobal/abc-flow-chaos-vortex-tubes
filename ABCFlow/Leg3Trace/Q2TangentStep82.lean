/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState83
import ABCFlow.Leg3Data.Q2TangentState82
import ABCFlow.Leg3Trace.Q2Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(5541176850003 : ℚ) / 72057594037927936, (25131805419137 : ℚ) / 288230376151711744⟩, ⟨(-130451996581649 : ℚ) / 576460752303423488, (-235917101071689 : ℚ) / 1152921504606846976⟩, ⟨(-147236552969763 : ℚ) / 576460752303423488, (-260273118668451 : ℚ) / 1152921504606846976⟩], ![⟨(297165128010885 : ℚ) / 1152921504606846976, (358910611684669 : ℚ) / 1152921504606846976⟩, ⟨(-1194070479911121 : ℚ) / 1152921504606846976, (-1103470638893971 : ℚ) / 1152921504606846976⟩, ⟨(-510299472083863 : ℚ) / 576460752303423488, (-432000489171085 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg3Trace.Q2.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
