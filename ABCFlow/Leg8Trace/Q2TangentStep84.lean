/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState85
import ABCFlow.Leg8Data.Q2TangentState84
import ABCFlow.Leg8Trace.Q2Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(9273302859661 : ℚ) / 144115188075855872, (92688706210413 : ℚ) / 1152921504606846976⟩, ⟨(-402098582888687 : ℚ) / 1152921504606846976, (-356514314847009 : ℚ) / 1152921504606846976⟩, ⟨(-455847202368237 : ℚ) / 1152921504606846976, (-405463827168705 : ℚ) / 1152921504606846976⟩], ![⟨(86690800395517 : ℚ) / 576460752303423488, (121727863047133 : ℚ) / 576460752303423488⟩, ⟨(-183964375073993 : ℚ) / 144115188075855872, (-1322458357491221 : ℚ) / 1152921504606846976⟩, ⟨(-692470518159043 : ℚ) / 576460752303423488, (-149704427713799 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg8Trace.Q2.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
