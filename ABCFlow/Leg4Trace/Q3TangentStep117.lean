/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState118
import ABCFlow.Leg4Data.Q3TangentState117
import ABCFlow.Leg4Trace.Q3Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(6943920951455 : ℚ) / 72057594037927936, (134845602890957 : ℚ) / 1152921504606846976⟩, ⟨(-120959770315171 : ℚ) / 1152921504606846976, (-80088575452719 : ℚ) / 1152921504606846976⟩, ⟨(-294210861993697 : ℚ) / 1152921504606846976, (-284323013511815 : ℚ) / 1152921504606846976⟩], ![⟨(15261512601133 : ℚ) / 36028797018963968, (589503397870461 : ℚ) / 1152921504606846976⟩, ⟨(-47435484603465 : ℚ) / 144115188075855872, (-210642872781913 : ℚ) / 1152921504606846976⟩, ⟨(-68293539513561 : ℚ) / 72057594037927936, (-262815684006903 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg4Trace.Q3.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
