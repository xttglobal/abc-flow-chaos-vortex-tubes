/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState10
import ABCFlow.Leg3Data.Q1TangentState9
import ABCFlow.Leg3Trace.Q1Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-13310836407 : ℚ) / 1152921504606846976, (158727212585 : ℚ) / 1152921504606846976⟩, ⟨(-1359495779791 : ℚ) / 1152921504606846976, (-1210052299141 : ℚ) / 1152921504606846976⟩, ⟨(1140088061111 : ℚ) / 1152921504606846976, (590550939775 : ℚ) / 576460752303423488⟩], ![⟨(-143381849476653 : ℚ) / 576460752303423488, (-260478356038111 : ℚ) / 1152921504606846976⟩, ⟨(-7573190817783 : ℚ) / 36028797018963968, (-13054634624151 : ℚ) / 72057594037927936⟩, ⟨(-101422311632071 : ℚ) / 576460752303423488, (-174045846357241 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg3Trace.Q1.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
