/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState29
import ABCFlow.M0QuadraticData.TangentState28
import ABCFlow.M0QuadraticTrace.Step28

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step28 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(-3373809158463 : ℚ) / 576460752303423488, (-5900283384797 : ℚ) / 1152921504606846976⟩, ⟨(727349626419 : ℚ) / 576460752303423488, (926176388381 : ℚ) / 576460752303423488⟩, ⟨(-2741293841105 : ℚ) / 576460752303423488, (-2458373884813 : ℚ) / 576460752303423488⟩], ![⟨(59868871040245 : ℚ) / 1152921504606846976, (30636630383899 : ℚ) / 576460752303423488⟩, ⟨(690679870946767 : ℚ) / 1152921504606846976, (708356060316465 : ℚ) / 1152921504606846976⟩, ⟨(701973230655931 : ℚ) / 1152921504606846976, (724159998742625 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts M0QuadraticTrace.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
