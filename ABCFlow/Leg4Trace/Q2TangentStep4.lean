/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState5
import ABCFlow.Leg4Data.Q2TangentState4
import ABCFlow.Leg4Trace.Q2Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-569114023117 : ℚ) / 1152921504606846976, (-126083404451 : ℚ) / 288230376151711744⟩, ⟨(-206537977879 : ℚ) / 144115188075855872, (-405469354329 : ℚ) / 288230376151711744⟩, ⟨(84760750305 : ℚ) / 144115188075855872, (51851016595 : ℚ) / 72057594037927936⟩], ![⟨(-373139329498601 : ℚ) / 1152921504606846976, (-182286605960267 : ℚ) / 576460752303423488⟩, ⟨(-56059631020417 : ℚ) / 1152921504606846976, (-3921360179257 : ℚ) / 576460752303423488⟩, ⟨(-74641038455679 : ℚ) / 1152921504606846976, (-55781774916089 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg4Trace.Q2.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
