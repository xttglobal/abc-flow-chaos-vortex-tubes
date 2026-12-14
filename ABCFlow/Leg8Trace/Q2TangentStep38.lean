/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState39
import ABCFlow.Leg8Data.Q2TangentState38
import ABCFlow.Leg8Trace.Q2Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(3711830945337 : ℚ) / 144115188075855872, (2157094215175 : ℚ) / 72057594037927936⟩, ⟨(-18635808116941 : ℚ) / 1152921504606846976, (-15320217246289 : ℚ) / 1152921504606846976⟩, ⟨(10258527552555 : ℚ) / 576460752303423488, (2961537401303 : ℚ) / 144115188075855872⟩], ![⟨(62612820145199 : ℚ) / 576460752303423488, (150693833340045 : ℚ) / 1152921504606846976⟩, ⟨(-812677111849307 : ℚ) / 1152921504606846976, (-809261385883031 : ℚ) / 1152921504606846976⟩, ⟨(-19219348638171 : ℚ) / 36028797018963968, (-582067806747457 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg8Trace.Q2.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
