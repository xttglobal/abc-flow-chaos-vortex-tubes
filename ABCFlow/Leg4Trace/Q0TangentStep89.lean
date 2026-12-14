/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState90
import ABCFlow.Leg4Data.Q0TangentState89
import ABCFlow.Leg4Trace.Q0Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-213463209341 : ℚ) / 72057594037927936, (2698424838055 : ℚ) / 144115188075855872⟩, ⟨(-573241703682235 : ℚ) / 1152921504606846976, (-125503117020895 : ℚ) / 288230376151711744⟩, ⟨(-620654194596589 : ℚ) / 1152921504606846976, (-69039689726533 : ℚ) / 144115188075855872⟩], ![⟨(-74777443226913 : ℚ) / 1152921504606846976, (4636895729875 : ℚ) / 576460752303423488⟩, ⟨(-253856378613449 : ℚ) / 144115188075855872, (-891006666645441 : ℚ) / 576460752303423488⟩, ⟨(-2007060766526795 : ℚ) / 1152921504606846976, (-1754295919078265 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg4Trace.Q0.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
