/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState52
import ABCFlow.Leg3Data.Q1TangentState51
import ABCFlow.Leg3Trace.Q1Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(184487959143283 : ℚ) / 1152921504606846976, (215725295542519 : ℚ) / 1152921504606846976⟩, ⟨(-169544889006915 : ℚ) / 1152921504606846976, (-141977096959867 : ℚ) / 1152921504606846976⟩, ⟨(135490578530175 : ℚ) / 1152921504606846976, (9997085280467 : ℚ) / 72057594037927936⟩], ![⟨(1118170101853959 : ℚ) / 1152921504606846976, (1316510421847785 : ℚ) / 1152921504606846976⟩, ⟨(-1511075532757595 : ℚ) / 1152921504606846976, (-168799874452739 : ℚ) / 144115188075855872⟩, ⟨(63449459960787 : ℚ) / 144115188075855872, (350805773640805 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg3Trace.Q1.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
