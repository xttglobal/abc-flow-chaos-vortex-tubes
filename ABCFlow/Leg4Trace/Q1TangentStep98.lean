/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState99
import ABCFlow.Leg4Data.Q1TangentState98
import ABCFlow.Leg4Trace.Q1Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-15529811160181 : ℚ) / 72057594037927936, (-228808353489315 : ℚ) / 1152921504606846976⟩, ⟨(-19490132768307 : ℚ) / 18014398509481984, (-600099966376197 : ℚ) / 576460752303423488⟩, ⟨(-1293702650184013 : ℚ) / 1152921504606846976, (-155105383808535 : ℚ) / 144115188075855872⟩], ![⟨(-408285850497421 : ℚ) / 576460752303423488, (-757064467227967 : ℚ) / 1152921504606846976⟩, ⟨(-4312959355258887 : ℚ) / 1152921504606846976, (-1031141802060395 : ℚ) / 288230376151711744⟩, ⟨(-272460937705267 : ℚ) / 72057594037927936, (-4144605700858623 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg4Trace.Q1.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
