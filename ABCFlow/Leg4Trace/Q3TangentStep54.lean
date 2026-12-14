/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState55
import ABCFlow.Leg4Data.Q3TangentState54
import ABCFlow.Leg4Trace.Q3Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(279300536339309 : ℚ) / 1152921504606846976, (162417119640289 : ℚ) / 576460752303423488⟩, ⟨(-134440683718819 : ℚ) / 576460752303423488, (-226933311171083 : ℚ) / 1152921504606846976⟩, ⟨(13293860332063 : ℚ) / 72057594037927936, (249537372248423 : ℚ) / 1152921504606846976⟩], ![⟨(375152678136875 : ℚ) / 288230376151711744, (1756424492709075 : ℚ) / 1152921504606846976⟩, ⟨(-940546354115613 : ℚ) / 576460752303423488, (-827929400365651 : ℚ) / 576460752303423488⟩, ⟨(927667442297121 : ℚ) / 1152921504606846976, (1174018781538623 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg4Trace.Q3.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
