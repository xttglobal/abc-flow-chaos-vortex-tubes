/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState75
import ABCFlow.Leg8Data.Q0TangentState74
import ABCFlow.Leg8Trace.Q0Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(220995895365855 : ℚ) / 1152921504606846976, (124593979268029 : ℚ) / 576460752303423488⟩, ⟨(-128572311187179 : ℚ) / 576460752303423488, (-235306005248427 : ℚ) / 1152921504606846976⟩, ⟨(-16943831275545 : ℚ) / 288230376151711744, (-3015296533257 : ℚ) / 144115188075855872⟩], ![⟨(436572566840063 : ℚ) / 576460752303423488, (1035049973315131 : ℚ) / 1152921504606846976⟩, ⟨(-1320346286277481 : ℚ) / 1152921504606846976, (-584852276781313 : ℚ) / 576460752303423488⟩, ⟨(133707417365105 : ℚ) / 1152921504606846976, (168133412255415 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg8Trace.Q0.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
