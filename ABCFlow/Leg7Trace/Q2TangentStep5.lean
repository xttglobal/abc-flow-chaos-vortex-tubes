/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState6
import ABCFlow.Leg7Data.Q2TangentState5
import ABCFlow.Leg7Trace.Q2Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-643193234749 : ℚ) / 1152921504606846976, (-529414870791 : ℚ) / 1152921504606846976⟩, ⟨(-511553614855 : ℚ) / 288230376151711744, (-1993498597123 : ℚ) / 1152921504606846976⟩, ⟨(991847947255 : ℚ) / 1152921504606846976, (572887114567 : ℚ) / 576460752303423488⟩], ![⟨(-90577024629121 : ℚ) / 288230376151711744, (-1361581572263 : ℚ) / 4503599627370496⟩, ⟨(-96940388011891 : ℚ) / 1152921504606846976, (-50628065559573 : ℚ) / 1152921504606846976⟩, ⟨(-102836479589923 : ℚ) / 1152921504606846976, (-40157209699587 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg7Trace.Q2.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
