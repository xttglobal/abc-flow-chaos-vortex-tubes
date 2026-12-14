/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState20
import ABCFlow.Leg7Data.Q2TangentState19
import ABCFlow.Leg7Trace.Q2Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(137559593297 : ℚ) / 72057594037927936, (2499759351189 : ℚ) / 1152921504606846976⟩, ⟨(-400387016465 : ℚ) / 1152921504606846976, (-177266871883 : ℚ) / 576460752303423488⟩, ⟨(1199777411465 : ℚ) / 576460752303423488, (2629047676949 : ℚ) / 1152921504606846976⟩], ![⟨(-42232383262309 : ℚ) / 576460752303423488, (-71631956468895 : ℚ) / 1152921504606846976⟩, ⟨(-65728857950097 : ℚ) / 144115188075855872, (-247800128910185 : ℚ) / 576460752303423488⟩, ⟨(-497427994099809 : ℚ) / 1152921504606846976, (-468426126343599 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg7Trace.Q2.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
