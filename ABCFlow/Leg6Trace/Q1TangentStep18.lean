/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState19
import ABCFlow.Leg6Data.Q1TangentState18
import ABCFlow.Leg6Trace.Q1Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(-4493590627209 : ℚ) / 288230376151711744, (-17754201326325 : ℚ) / 1152921504606846976⟩, ⟨(-23546723513271 : ℚ) / 1152921504606846976, (-22078519809763 : ℚ) / 1152921504606846976⟩, ⟨(-2616427405989 : ℚ) / 1152921504606846976, (-821813996739 : ℚ) / 576460752303423488⟩], ![⟨(-166858414015819 : ℚ) / 1152921504606846976, (-148142323661715 : ℚ) / 1152921504606846976⟩, ⟨(318488831297375 : ℚ) / 1152921504606846976, (181438588707937 : ℚ) / 576460752303423488⟩, ⟨(107733957640549 : ℚ) / 288230376151711744, (489945936568647 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg6Trace.Q1.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
