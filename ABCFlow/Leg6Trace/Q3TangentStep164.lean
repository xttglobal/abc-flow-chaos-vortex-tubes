/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState165
import ABCFlow.Leg6Data.Q3TangentState164
import ABCFlow.Leg6Trace.Q3Step164

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step164 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step164
  inputBox := box164
  outputBox := box165
  tubeBox := ![![⟨(180605130585873 : ℚ) / 1152921504606846976, (28837387365157 : ℚ) / 144115188075855872⟩, ⟨(68212713432937 : ℚ) / 72057594037927936, (1258926251812545 : ℚ) / 1152921504606846976⟩, ⟨(295752666973349 : ℚ) / 288230376151711744, (678595747791481 : ℚ) / 576460752303423488⟩], ![⟨(-184186432929577 : ℚ) / 576460752303423488, (-108390205647915 : ℚ) / 576460752303423488⟩, ⟨(-1612281913784399 : ℚ) / 576460752303423488, (-1382251210009387 : ℚ) / 576460752303423488⟩, ⟨(-809649865526197 : ℚ) / 288230376151711744, (-1384515388465127 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step164_accepted : step164.check = true := by
  apply step164.check_of_parts ABCFlow.Leg6Trace.Q3.step164_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
