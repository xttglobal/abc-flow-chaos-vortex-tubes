/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState74
import ABCFlow.Leg6Data.Q3TangentState73
import ABCFlow.Leg6Trace.Q3Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(-17187455829689 : ℚ) / 288230376151711744, (-58324554333391 : ℚ) / 1152921504606846976⟩, ⟨(-95551210627259 : ℚ) / 1152921504606846976, (-85832572028063 : ℚ) / 1152921504606846976⟩, ⟨(23332162567119 : ℚ) / 1152921504606846976, (9012337975595 : ℚ) / 288230376151711744⟩], ![⟨(-292550962600471 : ℚ) / 576460752303423488, (-121764936411207 : ℚ) / 288230376151711744⟩, ⟨(-534524115827979 : ℚ) / 576460752303423488, (-985070056639533 : ℚ) / 1152921504606846976⟩, ⟨(117161822472061 : ℚ) / 1152921504606846976, (63854796476777 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg6Trace.Q3.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
