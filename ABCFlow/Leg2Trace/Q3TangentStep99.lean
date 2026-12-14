/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState100
import ABCFlow.Leg2Data.Q3TangentState99
import ABCFlow.Leg2Trace.Q3Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-227371318173143 : ℚ) / 1152921504606846976, (-209843152675157 : ℚ) / 1152921504606846976⟩, ⟨(-531171667832817 : ℚ) / 576460752303423488, (-986247361739247 : ℚ) / 1152921504606846976⟩, ⟨(-1119423026469369 : ℚ) / 1152921504606846976, (-1047070205116881 : ℚ) / 1152921504606846976⟩], ![⟨(-808811169752545 : ℚ) / 1152921504606846976, (-361497647736459 : ℚ) / 576460752303423488⟩, ⟨(-2068939391623985 : ℚ) / 576460752303423488, (-3822953486068789 : ℚ) / 1152921504606846976⟩, ⟨(-4237285201017369 : ℚ) / 1152921504606846976, (-3941073423157853 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg2Trace.Q3.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
