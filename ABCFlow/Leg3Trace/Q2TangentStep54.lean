/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState55
import ABCFlow.Leg3Data.Q2TangentState54
import ABCFlow.Leg3Trace.Q2Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(145760014182929 : ℚ) / 576460752303423488, (336951264373137 : ℚ) / 1152921504606846976⟩, ⟨(-35092719679413 : ℚ) / 144115188075855872, (-119185506922405 : ℚ) / 576460752303423488⟩, ⟨(54963906742063 : ℚ) / 288230376151711744, (256079477967327 : ℚ) / 1152921504606846976⟩], ![⟨(448512900147535 : ℚ) / 288230376151711744, (1042477711740953 : ℚ) / 576460752303423488⟩, ⟨(-546129872590409 : ℚ) / 288230376151711744, (-60062037220573 : ℚ) / 36028797018963968⟩, ⟨(1162711532598045 : ℚ) / 1152921504606846976, (359512912848565 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg3Trace.Q2.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
