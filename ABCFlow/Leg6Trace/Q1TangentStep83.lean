/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState84
import ABCFlow.Leg6Data.Q1TangentState83
import ABCFlow.Leg6Trace.Q1Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(-17811811820115 : ℚ) / 1152921504606846976, (-15996830764815 : ℚ) / 1152921504606846976⟩, ⟨(-29620477708647 : ℚ) / 576460752303423488, (-1841101393729 : ℚ) / 36028797018963968⟩, ⟨(-5863577488255 : ℚ) / 144115188075855872, (-2622646698579 : ℚ) / 72057594037927936⟩], ![⟨(-42626659298131 : ℚ) / 576460752303423488, (-62381102302019 : ℚ) / 1152921504606846976⟩, ⟨(-218355135280887 : ℚ) / 288230376151711744, (-854612000037203 : ℚ) / 1152921504606846976⟩, ⟨(-340559605005229 : ℚ) / 576460752303423488, (-623090978457877 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg6Trace.Q1.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
