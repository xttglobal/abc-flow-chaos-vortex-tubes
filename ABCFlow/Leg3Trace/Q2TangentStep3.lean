/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState4
import ABCFlow.Leg3Data.Q2TangentState3
import ABCFlow.Leg3Trace.Q2Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-646938903615 : ℚ) / 1152921504606846976, (-150325024163 : ℚ) / 288230376151711744⟩, ⟨(-1760441737373 : ℚ) / 1152921504606846976, (-1698914225019 : ℚ) / 1152921504606846976⟩, ⟨(565254081117 : ℚ) / 1152921504606846976, (374155212651 : ℚ) / 576460752303423488⟩], ![⟨(-23600649514499 : ℚ) / 72057594037927936, (-93375813177713 : ℚ) / 288230376151711744⟩, ⟨(-10475582553115 : ℚ) / 1152921504606846976, (38172288085683 : ℚ) / 1152921504606846976⟩, ⟨(-55297417866183 : ℚ) / 1152921504606846976, (-39219385614297 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg3Trace.Q2.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
