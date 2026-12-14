/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState25
import ABCFlow.Leg4Data.Q3TangentState24
import ABCFlow.Leg4Trace.Q3Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(1681568439211 : ℚ) / 576460752303423488, (3815106672891 : ℚ) / 1152921504606846976⟩, ⟨(-37782018259 : ℚ) / 72057594037927936, (-235082390725 : ℚ) / 576460752303423488⟩, ⟨(1583630541069 : ℚ) / 576460752303423488, (3494744237957 : ℚ) / 1152921504606846976⟩], ![⟨(-38633477675501 : ℚ) / 1152921504606846976, (-3822103459945 : ℚ) / 144115188075855872⟩, ⟨(-40388455069957 : ℚ) / 72057594037927936, (-38753170460375 : ℚ) / 72057594037927936⟩, ⟨(-607767559399269 : ℚ) / 1152921504606846976, (-145785826716003 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg4Trace.Q3.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
