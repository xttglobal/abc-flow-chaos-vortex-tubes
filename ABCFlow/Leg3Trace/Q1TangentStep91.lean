/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState92
import ABCFlow.Leg3Data.Q1TangentState91
import ABCFlow.Leg3Trace.Q1Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-106863149525067 : ℚ) / 1152921504606846976, (-75234312125097 : ℚ) / 1152921504606846976⟩, ⟨(-196586300837851 : ℚ) / 288230376151711744, (-87490978436661 : ℚ) / 144115188075855872⟩, ⟨(-408420207777209 : ℚ) / 576460752303423488, (-366826952490717 : ℚ) / 576460752303423488⟩], ![⟨(-470950296293091 : ℚ) / 1152921504606846976, (-353720436738239 : ℚ) / 1152921504606846976⟩, ⟨(-3225796481515913 : ℚ) / 1152921504606846976, (-358374939014519 : ℚ) / 144115188075855872⟩, ⟨(-1589825599045005 : ℚ) / 576460752303423488, (-2823458133512017 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg3Trace.Q1.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
