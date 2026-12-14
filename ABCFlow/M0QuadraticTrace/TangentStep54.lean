/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState55
import ABCFlow.M0QuadraticData.TangentState54
import ABCFlow.M0QuadraticTrace.Step54

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step54 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(-42884317868805 : ℚ) / 144115188075855872, (-36901993049927 : ℚ) / 144115188075855872⟩, ⟨(111369016135887 : ℚ) / 576460752303423488, (261737675023997 : ℚ) / 1152921504606846976⟩, ⟨(-289795679241851 : ℚ) / 1152921504606846976, (-245255334689771 : ℚ) / 1152921504606846976⟩], ![⟨(1630445670898427 : ℚ) / 1152921504606846976, (1927288939766473 : ℚ) / 1152921504606846976⟩, ⟨(-1306190103761047 : ℚ) / 1152921504606846976, (-511265681461295 : ℚ) / 576460752303423488⟩, ⟨(1780491976405295 : ℚ) / 1152921504606846976, (2045027355679093 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts M0QuadraticTrace.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
