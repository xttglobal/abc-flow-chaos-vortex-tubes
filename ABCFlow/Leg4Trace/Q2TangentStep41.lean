/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState42
import ABCFlow.Leg4Data.Q2TangentState41
import ABCFlow.Leg4Trace.Q2Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(36089349519553 : ℚ) / 1152921504606846976, (2632992306477 : ℚ) / 72057594037927936⟩, ⟨(-25539713107845 : ℚ) / 1152921504606846976, (-10562143939553 : ℚ) / 576460752303423488⟩, ⟨(1546181255759 : ℚ) / 72057594037927936, (28928391864637 : ℚ) / 1152921504606846976⟩], ![⟨(85278716441291 : ℚ) / 576460752303423488, (203906812778011 : ℚ) / 1152921504606846976⟩, ⟨(-788098017206155 : ℚ) / 1152921504606846976, (-391945694165707 : ℚ) / 576460752303423488⟩, ⟨(-16279154741037 : ℚ) / 36028797018963968, (-237042456393641 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg4Trace.Q2.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
