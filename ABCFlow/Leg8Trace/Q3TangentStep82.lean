/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState83
import ABCFlow.Leg8Data.Q3TangentState82
import ABCFlow.Leg8Trace.Q3Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(107681253312445 : ℚ) / 1152921504606846976, (3826210127719 : ℚ) / 36028797018963968⟩, ⟨(-319880345024673 : ℚ) / 1152921504606846976, (-289063452881737 : ℚ) / 1152921504606846976⟩, ⟨(-22566589902697 : ℚ) / 72057594037927936, (-39887845845281 : ℚ) / 144115188075855872⟩], ![⟨(300611819372337 : ℚ) / 1152921504606846976, (364544998743553 : ℚ) / 1152921504606846976⟩, ⟨(-1224921158031485 : ℚ) / 1152921504606846976, (-1130860335150551 : ℚ) / 1152921504606846976⟩, ⟨(-1049771530620517 : ℚ) / 1152921504606846976, (-888920453423587 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg8Trace.Q3.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
