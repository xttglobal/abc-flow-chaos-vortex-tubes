/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState49
import ABCFlow.Leg8Data.Q1TangentState48
import ABCFlow.Leg8Trace.Q1Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(70007437753205 : ℚ) / 576460752303423488, (164176876544799 : ℚ) / 1152921504606846976⟩, ⟨(-120681851593445 : ℚ) / 1152921504606846976, (-25127272634703 : ℚ) / 288230376151711744⟩, ⟨(49836905272173 : ℚ) / 576460752303423488, (118022051782721 : ℚ) / 1152921504606846976⟩], ![⟨(692946307540395 : ℚ) / 1152921504606846976, (819728358774609 : ℚ) / 1152921504606846976⟩, ⟨(-141705804115337 : ℚ) / 144115188075855872, (-1047064935291463 : ℚ) / 1152921504606846976⟩, ⟨(3826502475981 : ℚ) / 72057594037927936, (192924226011323 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg8Trace.Q1.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
