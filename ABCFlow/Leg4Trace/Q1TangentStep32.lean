/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState33
import ABCFlow.Leg4Data.Q1TangentState32
import ABCFlow.Leg4Trace.Q1Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(4818852909771 : ℚ) / 576460752303423488, (11088879533585 : ℚ) / 1152921504606846976⟩, ⟨(-531199302743 : ℚ) / 144115188075855872, (-3406921431327 : ℚ) / 1152921504606846976⟩, ⟨(7332226456587 : ℚ) / 1152921504606846976, (8252695798377 : ℚ) / 1152921504606846976⟩], ![⟨(1309571527219 : ℚ) / 72057594037927936, (30437598358669 : ℚ) / 1152921504606846976⟩, ⟨(-97036032017499 : ℚ) / 144115188075855872, (-765201002349205 : ℚ) / 1152921504606846976⟩, ⟨(-699580758375935 : ℚ) / 1152921504606846976, (-86975628932541 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg4Trace.Q1.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
