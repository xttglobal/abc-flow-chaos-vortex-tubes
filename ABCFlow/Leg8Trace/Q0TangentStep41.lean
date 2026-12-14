/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState42
import ABCFlow.Leg8Data.Q0TangentState41
import ABCFlow.Leg8Trace.Q0Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(46793648353911 : ℚ) / 1152921504606846976, (13652527539231 : ℚ) / 288230376151711744⟩, ⟨(-33091169443585 : ℚ) / 1152921504606846976, (-13682821188987 : ℚ) / 576460752303423488⟩, ⟨(31962499199741 : ℚ) / 1152921504606846976, (18673652933461 : ℚ) / 576460752303423488⟩], ![⟨(13282471189837 : ℚ) / 72057594037927936, (15824162178981 : ℚ) / 72057594037927936⟩, ⟨(-103686154290833 : ℚ) / 144115188075855872, (-409683977154171 : ℚ) / 576460752303423488⟩, ⟨(-124580377653607 : ℚ) / 288230376151711744, (-55743814440015 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg8Trace.Q0.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
