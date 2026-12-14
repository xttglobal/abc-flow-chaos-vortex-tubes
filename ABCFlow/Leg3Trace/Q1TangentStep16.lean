/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState17
import ABCFlow.Leg3Data.Q1TangentState16
import ABCFlow.Leg3Trace.Q1Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(1247798315763 : ℚ) / 1152921504606846976, (362847687585 : ℚ) / 288230376151711744⟩, ⟨(-238110648179 : ℚ) / 576460752303423488, (-192347998051 : ℚ) / 576460752303423488⟩, ⟨(1630175067919 : ℚ) / 1152921504606846976, (1767676124211 : ℚ) / 1152921504606846976⟩], ![⟨(-128675133766665 : ℚ) / 1152921504606846976, (-110896868356085 : ℚ) / 1152921504606846976⟩, ⟨(-431262118487043 : ℚ) / 1152921504606846976, (-404170433083897 : ℚ) / 1152921504606846976⟩, ⟨(-398256033254839 : ℚ) / 1152921504606846976, (-185377060527079 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg3Trace.Q1.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
