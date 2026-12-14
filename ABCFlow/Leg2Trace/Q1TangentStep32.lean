/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState33
import ABCFlow.Leg2Data.Q1TangentState32
import ABCFlow.Leg2Trace.Q1Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(10993842990933 : ℚ) / 1152921504606846976, (12648203328845 : ℚ) / 1152921504606846976⟩, ⟨(-4839439127757 : ℚ) / 1152921504606846976, (-3877528768469 : ℚ) / 1152921504606846976⟩, ⟨(8367551846865 : ℚ) / 1152921504606846976, (9414325815989 : ℚ) / 1152921504606846976⟩], ![⟨(7926828712735 : ℚ) / 288230376151711744, (42950725570935 : ℚ) / 1152921504606846976⟩, ⟨(-97803217328235 : ℚ) / 144115188075855872, (-770338413698303 : ℚ) / 1152921504606846976⟩, ⟨(-172685364991893 : ℚ) / 288230376151711744, (-687906494179453 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg2Trace.Q1.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
