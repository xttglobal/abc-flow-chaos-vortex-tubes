/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState4
import ABCFlow.Leg3Data.Q0TangentState3
import ABCFlow.Leg3Trace.Q0Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-646896637501 : ℚ) / 1152921504606846976, (-75157912995 : ℚ) / 144115188075855872⟩, ⟨(-1760419248341 : ℚ) / 1152921504606846976, (-212362132965 : ℚ) / 144115188075855872⟩, ⟨(282660549301 : ℚ) / 576460752303423488, (374199270967 : ℚ) / 576460752303423488⟩], ![⟨(-377623166285987 : ℚ) / 1152921504606846976, (-186760858748013 : ℚ) / 576460752303423488⟩, ⟨(-1309716583269 : ℚ) / 144115188075855872, (38172064667323 : ℚ) / 1152921504606846976⟩, ⟨(-55237242375355 : ℚ) / 1152921504606846976, (-4896660512933 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg3Trace.Q0.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
