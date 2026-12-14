/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState38
import ABCFlow.Leg8Data.Q2TangentState37
import ABCFlow.Leg8Trace.Q2Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(400009531781 : ℚ) / 18014398509481984, (14854564268713 : ℚ) / 576460752303423488⟩, ⟨(-15332387320731 : ℚ) / 1152921504606846976, (-6284620406047 : ℚ) / 576460752303423488⟩, ⟨(17855192580159 : ℚ) / 1152921504606846976, (5131977948181 : ℚ) / 288230376151711744⟩], ![⟨(51878735769941 : ℚ) / 576460752303423488, (125644433570801 : ℚ) / 1152921504606846976⟩, ⟨(-810368874115649 : ℚ) / 1152921504606846976, (-403355955695457 : ℚ) / 576460752303423488⟩, ⟨(-320843738573645 : ℚ) / 576460752303423488, (-614513403459041 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg8Trace.Q2.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
