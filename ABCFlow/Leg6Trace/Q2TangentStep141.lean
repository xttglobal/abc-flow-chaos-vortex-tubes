/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState142
import ABCFlow.Leg6Data.Q2TangentState141
import ABCFlow.Leg6Trace.Q2Step141

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step141 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step141
  inputBox := box141
  outputBox := box142
  tubeBox := ![![⟨(-216670987900817 : ℚ) / 1152921504606846976, (-196222087798041 : ℚ) / 1152921504606846976⟩, ⟨(374950653225739 : ℚ) / 1152921504606846976, (204761942100407 : ℚ) / 576460752303423488⟩, ⟨(401032625296949 : ℚ) / 1152921504606846976, (114865253831245 : ℚ) / 288230376151711744⟩], ![⟨(90362797568575 : ℚ) / 288230376151711744, (227313870940265 : ℚ) / 576460752303423488⟩, ⟨(-324410708115313 : ℚ) / 288230376151711744, (-614564761695741 : ℚ) / 576460752303423488⟩, ⟨(-199810499533147 : ℚ) / 288230376151711744, (-307175559211091 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step141_accepted : step141.check = true := by
  apply step141.check_of_parts ABCFlow.Leg6Trace.Q2.step141_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
