/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState45
import ABCFlow.Leg2Data.Q0TangentState44
import ABCFlow.Leg2Trace.Q0Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(65574348998401 : ℚ) / 1152921504606846976, (76769608354437 : ℚ) / 1152921504606846976⟩, ⟨(-3196316502539 : ℚ) / 72057594037927936, (-5304781794949 : ℚ) / 144115188075855872⟩, ⟨(45267098582203 : ℚ) / 1152921504606846976, (13337880527193 : ℚ) / 288230376151711744⟩], ![⟨(11131668553153 : ℚ) / 36028797018963968, (422649329274003 : ℚ) / 1152921504606846976⟩, ⟨(-443078736658797 : ℚ) / 576460752303423488, (-214023495721657 : ℚ) / 288230376151711744⟩, ⟨(-309063138848901 : ℚ) / 1152921504606846976, (-231178016023097 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg2Trace.Q0.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
