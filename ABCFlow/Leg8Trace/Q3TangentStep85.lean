/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState86
import ABCFlow.Leg8Data.Q3TangentState85
import ABCFlow.Leg8Trace.Q3Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(27053938713083 : ℚ) / 576460752303423488, (9405239645075 : ℚ) / 144115188075855872⟩, ⟨(-28458756748883 : ℚ) / 72057594037927936, (-401276404837849 : ℚ) / 1152921504606846976⟩, ⟨(-63893233531571 : ℚ) / 144115188075855872, (-455021310078685 : ℚ) / 1152921504606846976⟩], ![⟨(103987907998349 : ℚ) / 1152921504606846976, (45071930450617 : ℚ) / 288230376151711744⟩, ⟨(-823642766151991 : ℚ) / 576460752303423488, (-1466273696434775 : ℚ) / 1152921504606846976⟩, ⟨(-1586403831593319 : ℚ) / 1152921504606846976, (-1379090856143149 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg8Trace.Q3.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
