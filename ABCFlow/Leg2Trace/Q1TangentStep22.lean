/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState23
import ABCFlow.Leg2Data.Q1TangentState22
import ABCFlow.Leg2Trace.Q1Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(1496505524833 : ℚ) / 576460752303423488, (1695187215105 : ℚ) / 576460752303423488⟩, ⟨(-210156787233 : ℚ) / 576460752303423488, (-350110693977 : ℚ) / 1152921504606846976⟩, ⟨(1494800484465 : ℚ) / 576460752303423488, (102839042153 : ℚ) / 36028797018963968⟩], ![⟨(-26435663591207 : ℚ) / 576460752303423488, (-21562997719839 : ℚ) / 576460752303423488⟩, ⟨(-595398593163195 : ℚ) / 1152921504606846976, (-17747949697695 : ℚ) / 36028797018963968⟩, ⟨(-69637813148711 : ℚ) / 144115188075855872, (-530957500736113 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg2Trace.Q1.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
