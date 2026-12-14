/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState150
import ABCFlow.Leg6Data.Q2TangentState149
import ABCFlow.Leg6Trace.Q2Step149

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step149 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step149
  inputBox := box149
  outputBox := box150
  tubeBox := ![![⟨(3980412288967 : ℚ) / 1152921504606846976, (52866834997475 : ℚ) / 1152921504606846976⟩, ⟨(1828212159759 : ℚ) / 2251799813685248, (536348959806437 : ℚ) / 576460752303423488⟩, ⟨(1024772411368797 : ℚ) / 1152921504606846976, (144366070971353 : ℚ) / 144115188075855872⟩], ![⟨(-17992089666009 : ℚ) / 72057594037927936, (-87148957318739 : ℚ) / 576460752303423488⟩, ⟨(-2799947958484789 : ℚ) / 1152921504606846976, (-2432642016791009 : ℚ) / 1152921504606846976⟩, ⟨(-1311388158619125 : ℚ) / 576460752303423488, (-1125494042444739 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step149_accepted : step149.check = true := by
  apply step149.check_of_parts ABCFlow.Leg6Trace.Q2.step149_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
