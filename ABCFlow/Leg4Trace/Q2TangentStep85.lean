/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState86
import ABCFlow.Leg4Data.Q2TangentState85
import ABCFlow.Leg4Trace.Q2Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(76730151159825 : ℚ) / 1152921504606846976, (45606274902821 : ℚ) / 576460752303423488⟩, ⟨(-344501526137631 : ℚ) / 1152921504606846976, (-306589155124631 : ℚ) / 1152921504606846976⟩, ⟨(-196058855716671 : ℚ) / 576460752303423488, (-348536578609111 : ℚ) / 1152921504606846976⟩], ![⟨(101645064234593 : ℚ) / 576460752303423488, (131381953717797 : ℚ) / 576460752303423488⟩, ⟨(-81055853339115 : ℚ) / 72057594037927936, (-1170080275048917 : ℚ) / 1152921504606846976⟩, ⟨(-1213624799732127 : ℚ) / 1152921504606846976, (-1045236134586613 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg4Trace.Q2.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
