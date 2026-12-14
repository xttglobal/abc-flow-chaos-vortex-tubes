/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState56
import ABCFlow.Leg6Data.Q1TangentState55
import ABCFlow.Leg6Trace.Q1Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(-33179193490373 : ℚ) / 1152921504606846976, (-25524444390429 : ℚ) / 1152921504606846976⟩, ⟨(-15741293176385 : ℚ) / 288230376151711744, (-13745873945081 : ℚ) / 288230376151711744⟩, ⟨(5545925017563 : ℚ) / 144115188075855872, (50892629065491 : ℚ) / 1152921504606846976⟩], ![⟨(-26113429549261 : ℚ) / 144115188075855872, (-135199128075507 : ℚ) / 1152921504606846976⟩, ⟨(-141729157289511 : ℚ) / 288230376151711744, (-237921371525063 : ℚ) / 576460752303423488⟩, ⟨(610074922209009 : ℚ) / 1152921504606846976, (82431980572661 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg6Trace.Q1.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
