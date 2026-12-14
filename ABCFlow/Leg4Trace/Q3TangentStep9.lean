/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState10
import ABCFlow.Leg4Data.Q3TangentState9
import ABCFlow.Leg4Trace.Q3Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-14760595191 : ℚ) / 1152921504606846976, (147280316395 : ℚ) / 1152921504606846976⟩, ⟨(-160027183083 : ℚ) / 144115188075855872, (-570045981147 : ℚ) / 576460752303423488⟩, ⟨(1069482462641 : ℚ) / 1152921504606846976, (1107735749989 : ℚ) / 1152921504606846976⟩], ![⟨(-286713584660499 : ℚ) / 1152921504606846976, (-260551586941053 : ℚ) / 1152921504606846976⟩, ⟨(-120753354637419 : ℚ) / 576460752303423488, (-103966885036701 : ℚ) / 576460752303423488⟩, ⟨(-101925273442465 : ℚ) / 576460752303423488, (-175016752997007 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg4Trace.Q3.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
