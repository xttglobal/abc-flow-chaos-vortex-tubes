/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState57
import ABCFlow.Leg3Data.Q3TangentState56
import ABCFlow.Leg3Trace.Q3Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(192570622118941 : ℚ) / 576460752303423488, (13672366433675 : ℚ) / 36028797018963968⟩, ⟨(-377799189992953 : ℚ) / 1152921504606846976, (-81688901635031 : ℚ) / 288230376151711744⟩, ⟨(73629910402639 : ℚ) / 288230376151711744, (42060242196183 : ℚ) / 144115188075855872⟩], ![⟨(2390375934460331 : ℚ) / 1152921504606846976, (1363871013682187 : ℚ) / 576460752303423488⟩, ⟨(-174539382437815 : ℚ) / 72057594037927936, (-2469560658872899 : ℚ) / 1152921504606846976⟩, ⟨(1728216821083917 : ℚ) / 1152921504606846976, (63934196433935 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg3Trace.Q3.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
