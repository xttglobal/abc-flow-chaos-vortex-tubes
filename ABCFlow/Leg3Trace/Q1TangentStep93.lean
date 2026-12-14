/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState94
import ABCFlow.Leg3Data.Q1TangentState93
import ABCFlow.Leg3Trace.Q1Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-167018431488873 : ℚ) / 1152921504606846976, (-135242106837349 : ℚ) / 1152921504606846976⟩, ⟨(-475358182739045 : ℚ) / 576460752303423488, (-863264549765617 : ℚ) / 1152921504606846976⟩, ⟨(-979029280933635 : ℚ) / 1152921504606846976, (-893297186606877 : ℚ) / 1152921504606846976⟩], ![⟨(-342876530778069 : ℚ) / 576460752303423488, (-568190481041235 : ℚ) / 1152921504606846976⟩, ⟨(-969263013013943 : ℚ) / 288230376151711744, (-1755042877147313 : ℚ) / 576460752303423488⟩, ⟨(-1920005454274003 : ℚ) / 576460752303423488, (-3470434901266945 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg3Trace.Q1.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
