/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState15
import ABCFlow.Leg4Data.Q2TangentState14
import ABCFlow.Leg4Trace.Q2Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(816947497171 : ℚ) / 1152921504606846976, (247886228953 : ℚ) / 288230376151711744⟩, ⟨(-318228247869 : ℚ) / 576460752303423488, (-130545914107 : ℚ) / 288230376151711744⟩, ⟨(1326151723351 : ℚ) / 1152921504606846976, (354689427795 : ℚ) / 288230376151711744⟩], ![⟨(-83382481167171 : ℚ) / 576460752303423488, (-145304655763077 : ℚ) / 1152921504606846976⟩, ⟨(-377155569779583 : ℚ) / 1152921504606846976, (-87610741672019 : ℚ) / 288230376151711744⟩, ⟨(-344846105833829 : ℚ) / 1152921504606846976, (-158431555281177 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg4Trace.Q2.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
