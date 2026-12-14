/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState129
import ABCFlow.Leg6Data.Q3TangentState128
import ABCFlow.Leg6Trace.Q3Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(-758291563095437 : ℚ) / 1152921504606846976, (-673161712095247 : ℚ) / 1152921504606846976⟩, ⟨(627190644746291 : ℚ) / 1152921504606846976, (704954278782767 : ℚ) / 1152921504606846976⟩, ⟨(-452255484442851 : ℚ) / 1152921504606846976, (-357182998642131 : ℚ) / 1152921504606846976⟩], ![⟨(2719952178633517 : ℚ) / 1152921504606846976, (789078392926761 : ℚ) / 288230376151711744⟩, ⟨(-27907280496561 : ℚ) / 9007199254740992, (-3144663235787861 : ℚ) / 1152921504606846976⟩, ⟨(2194866024750601 : ℚ) / 1152921504606846976, (1299170813401499 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg6Trace.Q3.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
