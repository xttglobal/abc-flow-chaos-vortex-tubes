/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState92
import ABCFlow.N0ReturnData.Q2TangentState91
import ABCFlow.N0ReturnTrace.Q2Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-127406828107485 : ℚ) / 1152921504606846976, (-45608112069597 : ℚ) / 576460752303423488⟩, ⟨(-906044813310383 : ℚ) / 1152921504606846976, (-403861084938743 : ℚ) / 576460752303423488⟩, ⟨(-470203370669327 : ℚ) / 576460752303423488, (-845506598565547 : ℚ) / 1152921504606846976⟩], ![⟨(-61992397287045 : ℚ) / 144115188075855872, (-47091973273407 : ℚ) / 144115188075855872⟩, ⟨(-1653570364396501 : ℚ) / 576460752303423488, (-735896052176257 : ℚ) / 288230376151711744⟩, ⟨(-407546775510477 : ℚ) / 144115188075855872, (-1449375160173135 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.N0ReturnTrace.Q2.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
