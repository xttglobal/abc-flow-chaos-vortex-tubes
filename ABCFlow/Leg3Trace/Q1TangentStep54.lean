/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState55
import ABCFlow.Leg3Data.Q1TangentState54
import ABCFlow.Leg3Trace.Q1Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(18227095833369 : ℚ) / 72057594037927936, (84265992347943 : ℚ) / 288230376151711744⟩, ⟨(-140439652223577 : ℚ) / 576460752303423488, (-14906365090905 : ℚ) / 72057594037927936⟩, ⟨(219956927103095 : ℚ) / 1152921504606846976, (64045302188015 : ℚ) / 288230376151711744⟩], ![⟨(895072758668621 : ℚ) / 576460752303423488, (2080327388426075 : ℚ) / 1152921504606846976⟩, ⟨(-2180571687068781 : ℚ) / 1152921504606846976, (-959320019675205 : ℚ) / 576460752303423488⟩, ⟨(1160386726659269 : ℚ) / 1152921504606846976, (1435146000381673 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg3Trace.Q1.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
