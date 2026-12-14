/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState116
import ABCFlow.Leg4Data.Q0TangentState115
import ABCFlow.Leg4Trace.Q0Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(75359631466355 : ℚ) / 1152921504606846976, (47560386599379 : ℚ) / 576460752303423488⟩, ⟨(-193910572407795 : ℚ) / 1152921504606846976, (-19008872649821 : ℚ) / 144115188075855872⟩, ⟨(-312337821918215 : ℚ) / 1152921504606846976, (-290284372694481 : ℚ) / 1152921504606846976⟩], ![⟨(353979272288709 : ℚ) / 1152921504606846976, (432648335833407 : ℚ) / 1152921504606846976⟩, ⟨(-322655597525117 : ℚ) / 576460752303423488, (-120420902660003 : ℚ) / 288230376151711744⟩, ⟨(-1104959230677173 : ℚ) / 1152921504606846976, (-1029899718138085 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg4Trace.Q0.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
