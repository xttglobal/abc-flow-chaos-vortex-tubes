/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState67
import ABCFlow.Leg4Data.Q3TangentState66
import ABCFlow.Leg4Trace.Q3Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(564286547360567 : ℚ) / 1152921504606846976, (309098073564871 : ℚ) / 576460752303423488⟩, ⟨(-296620871886597 : ℚ) / 576460752303423488, (-544431847828803 : ℚ) / 1152921504606846976⟩, ⟨(201436101487707 : ℚ) / 576460752303423488, (229670654437279 : ℚ) / 576460752303423488⟩], ![⟨(186931491931401 : ℚ) / 72057594037927936, (829332966519611 : ℚ) / 288230376151711744⟩, ⟨(-3543020516376723 : ℚ) / 1152921504606846976, (-1615816017714145 : ℚ) / 576460752303423488⟩, ⟨(1246393772851423 : ℚ) / 576460752303423488, (2789076707792107 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg4Trace.Q3.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
