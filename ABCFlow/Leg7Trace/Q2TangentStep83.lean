/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState84
import ABCFlow.Leg7Data.Q2TangentState83
import ABCFlow.Leg7Trace.Q2Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(113271910655283 : ℚ) / 1152921504606846976, (4031829103843 : ℚ) / 36028797018963968⟩, ⟨(-339372050223411 : ℚ) / 1152921504606846976, (-76654036306019 : ℚ) / 288230376151711744⟩, ⟨(-382035639590721 : ℚ) / 1152921504606846976, (-337447777296837 : ℚ) / 1152921504606846976⟩], ![⟨(325844041736667 : ℚ) / 1152921504606846976, (397265590987227 : ℚ) / 1152921504606846976⟩, ⟨(-1354031739181145 : ℚ) / 1152921504606846976, (-1248310852016945 : ℚ) / 1152921504606846976⟩, ⟨(-579351280012697 : ℚ) / 576460752303423488, (-979823137555969 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg7Trace.Q2.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
