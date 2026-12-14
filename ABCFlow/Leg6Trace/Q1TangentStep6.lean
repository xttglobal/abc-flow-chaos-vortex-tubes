/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState7
import ABCFlow.Leg6Data.Q1TangentState6
import ABCFlow.Leg6Trace.Q1Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-13678665614151 : ℚ) / 1152921504606846976, (-13273556377835 : ℚ) / 1152921504606846976⟩, ⟨(-1129849608759 : ℚ) / 144115188075855872, (-7836747072287 : ℚ) / 1152921504606846976⟩, ⟨(668523070387 : ℚ) / 576460752303423488, (1464966499429 : ℚ) / 1152921504606846976⟩], ![⟨(-5767732252643 : ℚ) / 288230376151711744, (-17517328599359 : ℚ) / 1152921504606846976⟩, ⟨(28055341117929 : ℚ) / 288230376151711744, (116782625821177 : ℚ) / 1152921504606846976⟩, ⟨(20330327529855 : ℚ) / 288230376151711744, (24213273084525 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg6Trace.Q1.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
