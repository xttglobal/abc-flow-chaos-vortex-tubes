/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState16
import ABCFlow.Leg3Data.Q0TangentState15
import ABCFlow.Leg3Trace.Q0Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(263815694993 : ℚ) / 288230376151711744, (312009840265 : ℚ) / 288230376151711744⟩, ⟨(-17706576869 : ℚ) / 36028797018963968, (-459304320563 : ℚ) / 1152921504606846976⟩, ⟨(756476456995 : ℚ) / 576460752303423488, (1630702278929 : ℚ) / 1152921504606846976⟩], ![⟨(-146499823131167 : ℚ) / 1152921504606846976, (-63415212669233 : ℚ) / 576460752303423488⟩, ⟨(-101046293638949 : ℚ) / 288230376151711744, (-377378213340865 : ℚ) / 1152921504606846976⟩, ⟨(-46362916000275 : ℚ) / 144115188075855872, (-343242303401149 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg3Trace.Q0.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
