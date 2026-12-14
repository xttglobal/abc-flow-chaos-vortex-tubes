/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState18
import ABCFlow.Leg3Data.Q2TangentState17
import ABCFlow.Leg3Trace.Q2Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1451076755751 : ℚ) / 1152921504606846976, (1669476784019 : ℚ) / 1152921504606846976⟩, ⟨(-25169434433 : ℚ) / 72057594037927936, (-327917966677 : ℚ) / 1152921504606846976⟩, ⟨(883546655243 : ℚ) / 576460752303423488, (1925088559525 : ℚ) / 1152921504606846976⟩], ![⟨(-112604498266439 : ℚ) / 1152921504606846976, (-48302021376843 : ℚ) / 576460752303423488⟩, ⟨(-114658740408639 : ℚ) / 288230376151711744, (-215620854740829 : ℚ) / 576460752303423488⟩, ⟨(-425549732248687 : ℚ) / 1152921504606846976, (-398142801805053 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg3Trace.Q2.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
