/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState117
import ABCFlow.Leg3Data.Q2TangentState116
import ABCFlow.Leg3Trace.Q2Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(25956729097683 : ℚ) / 288230376151711744, (124886920411305 : ℚ) / 1152921504606846976⟩, ⟨(-86916343812875 : ℚ) / 1152921504606846976, (-52386798391429 : ℚ) / 1152921504606846976⟩, ⟨(-123391030227131 : ℚ) / 576460752303423488, (-30170507252943 : ℚ) / 144115188075855872⟩], ![⟨(544556694913705 : ℚ) / 1152921504606846976, (10149503122045 : ℚ) / 18014398509481984⟩, ⟨(-148060955794559 : ℚ) / 576460752303423488, (-31963113220415 : ℚ) / 288230376151711744⟩, ⟨(-1106254304759353 : ℚ) / 1152921504606846976, (-263190128822319 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg3Trace.Q2.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
