/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState66
import ABCFlow.Leg2Data.Q1TangentState65
import ABCFlow.Leg2Trace.Q1Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(260178428385093 : ℚ) / 576460752303423488, (571340238565209 : ℚ) / 1152921504606846976⟩, ⟨(-545574430629255 : ℚ) / 1152921504606846976, (-499374370564537 : ℚ) / 1152921504606846976⟩, ⟨(355797551550355 : ℚ) / 1152921504606846976, (409437736564733 : ℚ) / 1152921504606846976⟩], ![⟨(741499321060575 : ℚ) / 288230376151711744, (3298698055558285 : ℚ) / 1152921504606846976⟩, ⟨(-1769456300748987 : ℚ) / 576460752303423488, (-3221311668141183 : ℚ) / 1152921504606846976⟩, ⟨(150797453326091 : ℚ) / 72057594037927936, (169618407152915 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg2Trace.Q1.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
