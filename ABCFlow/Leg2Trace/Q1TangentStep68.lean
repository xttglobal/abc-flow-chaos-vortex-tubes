/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState69
import ABCFlow.Leg2Data.Q1TangentState68
import ABCFlow.Leg2Trace.Q1Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(185923126740987 : ℚ) / 576460752303423488, (424258155034943 : ℚ) / 1152921504606846976⟩, ⟨(-409765640758573 : ℚ) / 1152921504606846976, (-2813940657461 : ℚ) / 9007199254740992⟩, ⟨(191224478980439 : ℚ) / 1152921504606846976, (62250946172021 : ℚ) / 288230376151711744⟩], ![⟨(2021484073258097 : ℚ) / 1152921504606846976, (1180029595115659 : ℚ) / 576460752303423488⟩, ⟨(-327939447337731 : ℚ) / 144115188075855872, (-2286130038691747 : ℚ) / 1152921504606846976⟩, ⟨(745841149181539 : ℚ) / 576460752303423488, (910294423389965 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg2Trace.Q1.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
