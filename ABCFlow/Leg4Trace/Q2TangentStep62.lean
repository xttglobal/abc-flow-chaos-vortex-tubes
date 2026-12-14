/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState63
import ABCFlow.Leg4Data.Q2TangentState62
import ABCFlow.Leg4Trace.Q2Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(166408360351491 : ℚ) / 288230376151711744, (349514192954973 : ℚ) / 576460752303423488⟩, ⟨(-81704469954857 : ℚ) / 144115188075855872, (-153708303661639 : ℚ) / 288230376151711744⟩, ⟨(523346161508915 : ℚ) / 1152921504606846976, (137236241504651 : ℚ) / 288230376151711744⟩], ![⟨(3609200350238985 : ℚ) / 1152921504606846976, (3798429940595379 : ℚ) / 1152921504606846976⟩, ⟨(-1970573373873199 : ℚ) / 576460752303423488, (-3726875136525473 : ℚ) / 1152921504606846976⟩, ⟨(746879152185791 : ℚ) / 288230376151711744, (397698505783865 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg4Trace.Q2.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
