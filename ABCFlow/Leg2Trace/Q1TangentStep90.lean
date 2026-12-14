/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState91
import ABCFlow.Leg2Data.Q1TangentState90
import ABCFlow.Leg2Trace.Q1Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-85862273371159 : ℚ) / 1152921504606846976, (-13392900898983 : ℚ) / 288230376151711744⟩, ⟨(-377013163553611 : ℚ) / 576460752303423488, (-666518959644059 : ℚ) / 1152921504606846976⟩, ⟨(-788928160027491 : ℚ) / 1152921504606846976, (-705475412441835 : ℚ) / 1152921504606846976⟩], ![⟨(-379714815905711 : ℚ) / 1152921504606846976, (-66293833800369 : ℚ) / 288230376151711744⟩, ⟨(-1475692618870583 : ℚ) / 576460752303423488, (-2607713964514117 : ℚ) / 1152921504606846976⟩, ⟨(-1452820038357689 : ℚ) / 576460752303423488, (-1283109251860519 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg2Trace.Q1.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
