/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState97
import ABCFlow.Leg6Data.Q2TangentState96
import ABCFlow.Leg6Trace.Q2Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-33077802154131 : ℚ) / 1152921504606846976, (-7234348030429 : ℚ) / 288230376151711744⟩, ⟨(-52272052435993 : ℚ) / 1152921504606846976, (-24364621099157 : ℚ) / 576460752303423488⟩, ⟨(-20998900810427 : ℚ) / 288230376151711744, (-40876339608129 : ℚ) / 576460752303423488⟩], ![⟨(94761106435391 : ℚ) / 1152921504606846976, (114433068093085 : ℚ) / 1152921504606846976⟩, ⟨(-539448865049257 : ℚ) / 576460752303423488, (-267664774569523 : ℚ) / 288230376151711744⟩, ⟨(-933172473306123 : ℚ) / 1152921504606846976, (-913247883352435 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg6Trace.Q2.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
