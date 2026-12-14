/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState6
import ABCFlow.Leg7Data.Q3TangentState5
import ABCFlow.Leg7Trace.Q3Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-643209597201 : ℚ) / 1152921504606846976, (-132355805179 : ℚ) / 288230376151711744⟩, ⟨(-2046230062947 : ℚ) / 1152921504606846976, (-996759394637 : ℚ) / 576460752303423488⟩, ⟨(247945124283 : ℚ) / 288230376151711744, (572846375543 : ℚ) / 576460752303423488⟩], ![⟨(-362295881191585 : ℚ) / 1152921504606846976, (-348549807122957 : ℚ) / 1152921504606846976⟩, ⟨(-96934072912303 : ℚ) / 1152921504606846976, (-1581999680489 : ℚ) / 36028797018963968⟩, ⟨(-102877166257129 : ℚ) / 1152921504606846976, (-80350293482697 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg7Trace.Q3.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
