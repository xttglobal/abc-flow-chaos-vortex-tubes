/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState57
import ABCFlow.Leg2Data.Q3TangentState56
import ABCFlow.Leg2Trace.Q3Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(412110689430877 : ℚ) / 1152921504606846976, (467575407002169 : ℚ) / 1152921504606846976⟩, ⟨(-25253064596825 : ℚ) / 72057594037927936, (-349877905174721 : ℚ) / 1152921504606846976⟩, ⟨(157368368716223 : ℚ) / 576460752303423488, (179543395805553 : ℚ) / 576460752303423488⟩], ![⟨(2426266650589175 : ℚ) / 1152921504606846976, (1382503047055123 : ℚ) / 576460752303423488⟩, ⟨(-2828926173696891 : ℚ) / 1152921504606846976, (-312959689331663 : ℚ) / 144115188075855872⟩, ⟨(1756739249899891 : ℚ) / 1152921504606846976, (2075479688377017 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg2Trace.Q3.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
