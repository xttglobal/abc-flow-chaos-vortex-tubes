/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState60
import ABCFlow.Leg3Data.Q2TangentState59
import ABCFlow.Leg3Trace.Q2Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(132615490778763 : ℚ) / 288230376151711744, (145009423900153 : ℚ) / 288230376151711744⟩, ⟨(-131237040775767 : ℚ) / 288230376151711744, (-473716778145561 : ℚ) / 1152921504606846976⟩, ⟨(409926565963259 : ℚ) / 1152921504606846976, (449352029413841 : ℚ) / 1152921504606846976⟩], ![⟨(3297177659495671 : ℚ) / 1152921504606846976, (3616971187846309 : ℚ) / 1152921504606846976⟩, ⟨(-3700787951589117 : ℚ) / 1152921504606846976, (-3374371146787129 : ℚ) / 1152921504606846976⟩, ⟨(324993443371555 : ℚ) / 144115188075855872, (2905575087599335 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg3Trace.Q2.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
