/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState23
import ABCFlow.Leg7Data.Q2TangentState22
import ABCFlow.Leg7Trace.Q2Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(3200891143161 : ℚ) / 1152921504606846976, (904809581797 : ℚ) / 288230376151711744⟩, ⟨(-234545874865 : ℚ) / 576460752303423488, (-403129733887 : ℚ) / 1152921504606846976⟩, ⟨(198160688427 : ℚ) / 72057594037927936, (3489234291353 : ℚ) / 1152921504606846976⟩], ![⟨(-6579442389839 : ℚ) / 144115188075855872, (-21501524861095 : ℚ) / 576460752303423488⟩, ⟨(-616546202310431 : ℚ) / 1152921504606846976, (-293015603264545 : ℚ) / 576460752303423488⟩, ⟨(-583162572763989 : ℚ) / 1152921504606846976, (-554355076373267 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg7Trace.Q2.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
