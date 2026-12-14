/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState81
import ABCFlow.Leg3Data.Q2TangentState80
import ABCFlow.Leg3Trace.Q2Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(110374085266867 : ℚ) / 1152921504606846976, (121217164899505 : ℚ) / 1152921504606846976⟩, ⟨(-216961501187231 : ℚ) / 1152921504606846976, (-101001849259861 : ℚ) / 576460752303423488⟩, ⟨(-229190935583039 : ℚ) / 1152921504606846976, (-99439095344757 : ℚ) / 576460752303423488⟩], ![⟨(203826895735143 : ℚ) / 576460752303423488, (59543481042251 : ℚ) / 144115188075855872⟩, ⟨(-1051896381595575 : ℚ) / 1152921504606846976, (-1009091229179013 : ℚ) / 1152921504606846976⟩, ⟨(-22793879016431 : ℚ) / 36028797018963968, (-292726188894911 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg3Trace.Q2.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
