/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState62
import ABCFlow.Leg2Data.Q3TangentState61
import ABCFlow.Leg2Trace.Q3Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(156835337861377 : ℚ) / 288230376151711744, (164029398559523 : ℚ) / 288230376151711744⟩, ⟨(-305177755177215 : ℚ) / 576460752303423488, (-288043273865463 : ℚ) / 576460752303423488⟩, ⟨(481630348803291 : ℚ) / 1152921504606846976, (502591851974177 : ℚ) / 1152921504606846976⟩], ![⟨(3701655472175995 : ℚ) / 1152921504606846976, (3876360650696195 : ℚ) / 1152921504606846976⟩, ⟨(-2013304591865251 : ℚ) / 576460752303423488, (-955873758023507 : ℚ) / 288230376151711744⟩, ⟨(187743377242355 : ℚ) / 72057594037927936, (3184384387928147 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg2Trace.Q3.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
