/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState88
import ABCFlow.Leg6Data.Q3TangentState87
import ABCFlow.Leg6Trace.Q3Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(-1840961912565 : ℚ) / 144115188075855872, (-1811856236519 : ℚ) / 144115188075855872⟩, ⟨(-60466328983201 : ℚ) / 1152921504606846976, (-60008375554371 : ℚ) / 1152921504606846976⟩, ⟨(-61990566496193 : ℚ) / 1152921504606846976, (-58325981343125 : ℚ) / 1152921504606846976⟩], ![⟨(-5037598657561 : ℚ) / 288230376151711744, (-785291296519 : ℚ) / 144115188075855872⟩, ⟨(-480148821073897 : ℚ) / 576460752303423488, (-936706725140559 : ℚ) / 1152921504606846976⟩, ⟨(-850322948427153 : ℚ) / 1152921504606846976, (-101181507726461 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg6Trace.Q3.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
