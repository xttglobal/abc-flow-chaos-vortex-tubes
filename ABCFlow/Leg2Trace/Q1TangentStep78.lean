/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState79
import ABCFlow.Leg2Data.Q1TangentState78
import ABCFlow.Leg2Trace.Q1Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(136457861625191 : ℚ) / 1152921504606846976, (37430895202523 : ℚ) / 288230376151711744⟩, ⟨(-51178070551755 : ℚ) / 288230376151711744, (-197700180663119 : ℚ) / 1152921504606846976⟩, ⟨(-92188114487227 : ℚ) / 576460752303423488, (-153571914674973 : ℚ) / 1152921504606846976⟩], ![⟨(258848883714003 : ℚ) / 576460752303423488, (602822432833037 : ℚ) / 1152921504606846976⟩, ⟨(-127887158415915 : ℚ) / 144115188075855872, (-986582103537835 : ℚ) / 1152921504606846976⟩, ⟨(-474345377346175 : ℚ) / 1152921504606846976, (-325820632059895 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg2Trace.Q1.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
