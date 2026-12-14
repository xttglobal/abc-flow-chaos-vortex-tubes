/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState73
import ABCFlow.Leg3Data.Q1TangentState72
import ABCFlow.Leg3Trace.Q1Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(222184957466521 : ℚ) / 1152921504606846976, (15883475953255 : ℚ) / 72057594037927936⟩, ⟨(-251309341029671 : ℚ) / 1152921504606846976, (-111231923784653 : ℚ) / 576460752303423488⟩, ⟨(13222728271175 : ℚ) / 1152921504606846976, (3477350785079 : ℚ) / 72057594037927936⟩], ![⟨(285942589826629 : ℚ) / 288230376151711744, (340797300927715 : ℚ) / 288230376151711744⟩, ⟨(-203177481974997 : ℚ) / 144115188075855872, (-703565658323009 : ℚ) / 576460752303423488⟩, ⟨(511345763580365 : ℚ) / 1152921504606846976, (758321145375433 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg3Trace.Q1.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
