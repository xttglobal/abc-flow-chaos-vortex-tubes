/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState117
import ABCFlow.Leg4Data.Q3TangentState116
import ABCFlow.Leg4Trace.Q3Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(46254689664299 : ℚ) / 576460752303423488, (113953608358543 : ℚ) / 1152921504606846976⟩, ⟨(-157878256151989 : ℚ) / 1152921504606846976, (-116997516552599 : ℚ) / 1152921504606846976⟩, ⟨(-300694877473387 : ℚ) / 1152921504606846976, (-17794183689437 : ℚ) / 72057594037927936⟩], ![⟨(52485587192509 : ℚ) / 144115188075855872, (509053879571601 : ℚ) / 1152921504606846976⟩, ⟨(-519651096659865 : ℚ) / 1152921504606846976, (-177508538540963 : ℚ) / 576460752303423488⟩, ⟨(-1094724790046259 : ℚ) / 1152921504606846976, (-520110250352975 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg4Trace.Q3.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
