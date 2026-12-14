/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState84
import ABCFlow.Leg6Data.Q2TangentState83
import ABCFlow.Leg6Trace.Q2Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(-2228189663551 : ℚ) / 144115188075855872, (-16006710682925 : ℚ) / 1152921504606846976⟩, ⟨(-59267183484897 : ℚ) / 1152921504606846976, (-29470225916227 : ℚ) / 576460752303423488⟩, ⟨(-23450599560425 : ℚ) / 576460752303423488, (-41949801055351 : ℚ) / 1152921504606846976⟩], ![⟨(-10696230842825 : ℚ) / 144115188075855872, (-62633444144433 : ℚ) / 1152921504606846976⟩, ⟨(-109260752717045 : ℚ) / 144115188075855872, (-427639045660961 : ℚ) / 576460752303423488⟩, ⟨(-340628222685265 : ℚ) / 576460752303423488, (-623128291351451 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg6Trace.Q2.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
