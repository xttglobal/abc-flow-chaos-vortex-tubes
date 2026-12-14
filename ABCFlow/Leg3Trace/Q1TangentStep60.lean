/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState61
import ABCFlow.Leg3Data.Q1TangentState60
import ABCFlow.Leg3Trace.Q1Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(70876939618253 : ℚ) / 144115188075855872, (152106593393935 : ℚ) / 288230376151711744⟩, ⟨(-558575846773957 : ℚ) / 1152921504606846976, (-128431793662351 : ℚ) / 288230376151711744⟩, ⟨(437939878427291 : ℚ) / 1152921504606846976, (117565221648041 : ℚ) / 288230376151711744⟩], ![⟨(1757290641996801 : ℚ) / 576460752303423488, (1890291748731669 : ℚ) / 576460752303423488⟩, ⟨(-1947004073976267 : ℚ) / 576460752303423488, (-451270918537995 : ℚ) / 144115188075855872⟩, ⟨(11012993980743 : ℚ) / 4503599627370496, (384932019276373 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg3Trace.Q1.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
