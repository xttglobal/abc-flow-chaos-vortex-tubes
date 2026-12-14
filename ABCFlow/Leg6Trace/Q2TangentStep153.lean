/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState154
import ABCFlow.Leg6Data.Q2TangentState153
import ABCFlow.Leg6Trace.Q2Step153

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step153 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step153
  inputBox := box153
  outputBox := box154
  tubeBox := ![![⟨(210570747626125 : ℚ) / 1152921504606846976, (270299499191625 : ℚ) / 1152921504606846976⟩, ⟨(755936094158981 : ℚ) / 576460752303423488, (1682337149874811 : ℚ) / 1152921504606846976⟩, ⟨(1576637411503923 : ℚ) / 1152921504606846976, (1741935165145501 : ℚ) / 1152921504606846976⟩], ![⟨(-184551268928005 : ℚ) / 288230376151711744, (-302224508733019 : ℚ) / 576460752303423488⟩, ⟨(-4270331779449143 : ℚ) / 1152921504606846976, (-118654198622123 : ℚ) / 36028797018963968⟩, ⟨(-2050035658511805 : ℚ) / 576460752303423488, (-905742009644161 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step153_accepted : step153.check = true := by
  apply step153.check_of_parts ABCFlow.Leg6Trace.Q2.step153_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
