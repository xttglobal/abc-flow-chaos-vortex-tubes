/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState109
import ABCFlow.Leg8Data.Q1TangentState108
import ABCFlow.Leg8Trace.Q1Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-25809307674095 : ℚ) / 1152921504606846976, (-755328332809 : ℚ) / 1152921504606846976⟩, ⟨(-456596932427999 : ℚ) / 1152921504606846976, (-194566515100605 : ℚ) / 576460752303423488⟩, ⟨(-516504300230877 : ℚ) / 1152921504606846976, (-224674720338869 : ℚ) / 576460752303423488⟩], ![⟨(6818432672943 : ℚ) / 288230376151711744, (114034092533127 : ℚ) / 1152921504606846976⟩, ⟨(-1561846048780315 : ℚ) / 1152921504606846976, (-660240682915251 : ℚ) / 576460752303423488⟩, ⟨(-1717662583229879 : ℚ) / 1152921504606846976, (-1490048858145665 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg8Trace.Q1.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
