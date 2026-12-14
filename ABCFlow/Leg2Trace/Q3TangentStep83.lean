/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState84
import ABCFlow.Leg2Data.Q3TangentState83
import ABCFlow.Leg2Trace.Q3Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(78642892253803 : ℚ) / 1152921504606846976, (5806135276027 : ℚ) / 72057594037927936⟩, ⟨(-312745040298979 : ℚ) / 1152921504606846976, (-279438194109111 : ℚ) / 1152921504606846976⟩, ⟨(-355785618283485 : ℚ) / 1152921504606846976, (-39489363464127 : ℚ) / 144115188075855872⟩], ![⟨(232265220233039 : ℚ) / 1152921504606846976, (18593726694733 : ℚ) / 72057594037927936⟩, ⟨(-665750004891811 : ℚ) / 576460752303423488, (-605096208166913 : ℚ) / 576460752303423488⟩, ⟨(-303278858528875 : ℚ) / 288230376151711744, (-1041907851777497 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg2Trace.Q3.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
