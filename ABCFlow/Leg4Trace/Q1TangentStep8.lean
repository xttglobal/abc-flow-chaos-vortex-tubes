/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState9
import ABCFlow.Leg4Data.Q1TangentState8
import ABCFlow.Leg4Trace.Q1Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-165753976955 : ℚ) / 1152921504606846976, (-6390638803 : ℚ) / 576460752303423488⟩, ⟨(-703541846223 : ℚ) / 576460752303423488, (-1276899308585 : ℚ) / 1152921504606846976⟩, ⟨(513662596041 : ℚ) / 576460752303423488, (538904820979 : ℚ) / 576460752303423488⟩], ![⟨(-77823077454447 : ℚ) / 288230376151711744, (-71568333221301 : ℚ) / 288230376151711744⟩, ⟨(-210917325445939 : ℚ) / 1152921504606846976, (-174098490041563 : ℚ) / 1152921504606846976⟩, ⟨(-87604735900477 : ℚ) / 576460752303423488, (-73499693324809 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg4Trace.Q1.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
