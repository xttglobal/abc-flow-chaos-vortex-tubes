/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState48
import ABCFlow.Leg4Data.Q1TangentState47
import ABCFlow.Leg4Trace.Q1Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(92449448261847 : ℚ) / 1152921504606846976, (108481145320997 : ℚ) / 1152921504606846976⟩, ⟨(-77756200240373 : ℚ) / 1152921504606846976, (-64672796266849 : ℚ) / 1152921504606846976⟩, ⟨(65657396860579 : ℚ) / 1152921504606846976, (9726808958255 : ℚ) / 144115188075855872⟩], ![⟨(473863150219561 : ℚ) / 1152921504606846976, (281083050194749 : ℚ) / 576460752303423488⟩, ⟨(-58479463304005 : ℚ) / 72057594037927936, (-55305407615749 : ℚ) / 72057594037927936⟩, ⟨(-16275884738057 : ℚ) / 144115188075855872, (-30934322663865 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg4Trace.Q1.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
