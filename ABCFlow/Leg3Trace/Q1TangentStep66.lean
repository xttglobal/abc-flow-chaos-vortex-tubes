/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState67
import ABCFlow.Leg3Data.Q1TangentState66
import ABCFlow.Leg3Trace.Q1Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(449737304792301 : ℚ) / 1152921504606846976, (500727905663419 : ℚ) / 1152921504606846976⟩, ⟨(-480712076493631 : ℚ) / 1152921504606846976, (-54161351635775 : ℚ) / 144115188075855872⟩, ⟨(18219353878087 : ℚ) / 72057594037927936, (345974775491473 : ℚ) / 1152921504606846976⟩], ![⟨(20885172035739 : ℚ) / 9007199254740992, (3022148430750383 : ℚ) / 1152921504606846976⟩, ⟨(-1637607485504031 : ℚ) / 576460752303423488, (-1467079097432189 : ℚ) / 576460752303423488⟩, ⟨(2141367647995371 : ℚ) / 1152921504606846976, (1233901818010919 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg3Trace.Q1.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
