/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState40
import ABCFlow.Leg6Data.Q1TangentState39
import ABCFlow.Leg6Trace.Q1Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(8002162647697 : ℚ) / 576460752303423488, (8136059912321 : ℚ) / 576460752303423488⟩, ⟨(-27261648072711 : ℚ) / 1152921504606846976, (-25500973208823 : ℚ) / 1152921504606846976⟩, ⟨(48970645035 : ℚ) / 72057594037927936, (397367266085 : ℚ) / 144115188075855872⟩], ![⟨(99232644166071 : ℚ) / 1152921504606846976, (132078194553835 : ℚ) / 1152921504606846976⟩, ⟨(367336266034139 : ℚ) / 1152921504606846976, (226859863105899 : ℚ) / 576460752303423488⟩, ⟨(708958434555527 : ℚ) / 1152921504606846976, (6068160857261 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg6Trace.Q1.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
