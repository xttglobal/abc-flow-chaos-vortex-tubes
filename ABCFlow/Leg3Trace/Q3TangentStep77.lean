/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState78
import ABCFlow.Leg3Data.Q3TangentState77
import ABCFlow.Leg3Trace.Q3Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(141122755556757 : ℚ) / 1152921504606846976, (77782121008345 : ℚ) / 576460752303423488⟩, ⟨(-5879470067823 : ℚ) / 36028797018963968, (-23049888522407 : ℚ) / 144115188075855872⟩, ⟨(-142047022362197 : ℚ) / 1152921504606846976, (-7001695875481 : ℚ) / 72057594037927936⟩], ![⟨(598351008803645 : ℚ) / 1152921504606846976, (349265732559699 : ℚ) / 576460752303423488⟩, ⟨(-1061678133396507 : ℚ) / 1152921504606846976, (-498551618639623 : ℚ) / 576460752303423488⟩, ⟨(-9978467642921 : ℚ) / 36028797018963968, (-161771380309137 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg3Trace.Q3.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
