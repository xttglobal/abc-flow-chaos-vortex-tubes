/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState10
import ABCFlow.Leg4Data.Q2TangentState9
import ABCFlow.Leg4Trace.Q2Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-14764559963 : ℚ) / 1152921504606846976, (36820048807 : ℚ) / 288230376151711744⟩, ⟨(-1280176465007 : ℚ) / 1152921504606846976, (-570018756851 : ℚ) / 576460752303423488⟩, ⟨(1069583316375 : ℚ) / 1152921504606846976, (1107848815563 : ℚ) / 1152921504606846976⟩], ![⟨(-71683741367991 : ℚ) / 288230376151711744, (-130287018922991 : ℚ) / 576460752303423488⟩, ⟨(-120756338695553 : ℚ) / 576460752303423488, (-207940187880423 : ℚ) / 1152921504606846976⟩, ⟨(-203800779654079 : ℚ) / 1152921504606846976, (-87483938863523 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg4Trace.Q2.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
