/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState87
import ABCFlow.Leg6Data.Q2TangentState86
import ABCFlow.Leg6Trace.Q2Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(-14942679463109 : ℚ) / 1152921504606846976, (-14363894589129 : ℚ) / 1152921504606846976⟩, ⟨(-30046194800753 : ℚ) / 576460752303423488, (-29820111651061 : ℚ) / 576460752303423488⟩, ⟨(-58615507417297 : ℚ) / 1152921504606846976, (-54680042648337 : ℚ) / 1152921504606846976⟩], ![⟨(-16818907967517 : ℚ) / 576460752303423488, (-9145226079493 : ℚ) / 576460752303423488⟩, ⟨(-937447032240209 : ℚ) / 1152921504606846976, (-913931166488297 : ℚ) / 1152921504606846976⟩, ⟨(-814389224702647 : ℚ) / 1152921504606846976, (-769297485147515 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg6Trace.Q2.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
