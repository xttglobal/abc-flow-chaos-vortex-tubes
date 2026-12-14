/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState93
import ABCFlow.Leg2Data.Q2TangentState92
import ABCFlow.Leg2Trace.Q2Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-150579374404313 : ℚ) / 1152921504606846976, (-29200690206845 : ℚ) / 288230376151711744⟩, ⟨(-116445348691419 : ℚ) / 144115188075855872, (-839292750165681 : ℚ) / 1152921504606846976⟩, ⟨(-240395814794793 : ℚ) / 288230376151711744, (-218047021693205 : ℚ) / 288230376151711744⟩], ![⟨(-605196231723547 : ℚ) / 1152921504606846976, (-485079631248755 : ℚ) / 1152921504606846976⟩, ⟨(-3633872171042473 : ℚ) / 1152921504606846976, (-1633269868572917 : ℚ) / 576460752303423488⟩, ⟨(-1794455715427255 : ℚ) / 576460752303423488, (-3222623661478547 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg2Trace.Q2.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
