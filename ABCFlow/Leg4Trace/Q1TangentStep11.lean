/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState12
import ABCFlow.Leg4Data.Q1TangentState11
import ABCFlow.Leg4Trace.Q1Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(310992622201 : ℚ) / 1152921504606846976, (478574353213 : ℚ) / 1152921504606846976⟩, ⟨(-502969940923 : ℚ) / 576460752303423488, (-865017467609 : ℚ) / 1152921504606846976⟩, ⟨(571893233405 : ℚ) / 576460752303423488, (1191138837355 : ℚ) / 1152921504606846976⟩], ![⟨(-235783055594557 : ℚ) / 1152921504606846976, (-209823436856231 : ℚ) / 1152921504606846976⟩, ⟨(-297455253245445 : ℚ) / 1152921504606846976, (-268495422407303 : ℚ) / 1152921504606846976⟩, ⟨(-32623544063755 : ℚ) / 144115188075855872, (-232152083090851 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg4Trace.Q1.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
