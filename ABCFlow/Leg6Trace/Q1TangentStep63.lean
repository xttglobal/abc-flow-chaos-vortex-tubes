/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState64
import ABCFlow.Leg6Data.Q1TangentState63
import ABCFlow.Leg6Trace.Q1Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(-60761057330995 : ℚ) / 576460752303423488, (-54894022905553 : ℚ) / 576460752303423488⟩, ⟨(-38194363701475 : ℚ) / 288230376151711744, (-35328502047571 : ℚ) / 288230376151711744⟩, ⟨(13725446580113 : ℚ) / 144115188075855872, (117682290577575 : ℚ) / 1152921504606846976⟩], ![⟨(-529719885777407 : ℚ) / 576460752303423488, (-59010171785361 : ℚ) / 72057594037927936⟩, ⟨(-95231604970743 : ℚ) / 72057594037927936, (-1400536079178425 : ℚ) / 1152921504606846976⟩, ⟨(1127663716093263 : ℚ) / 1152921504606846976, (1189721887765313 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg6Trace.Q1.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
