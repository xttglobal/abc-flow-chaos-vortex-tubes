/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState104
import ABCFlow.Leg8Data.Q3TangentState103
import ABCFlow.Leg8Trace.Q3Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-40921928948939 : ℚ) / 288230376151711744, (-8164612392087 : ℚ) / 72057594037927936⟩, ⟨(-860538608720555 : ℚ) / 1152921504606846976, (-752587334367301 : ℚ) / 1152921504606846976⟩, ⟨(-929534213139777 : ℚ) / 1152921504606846976, (-818908177766159 : ℚ) / 1152921504606846976⟩], ![⟨(-449550276856649 : ℚ) / 1152921504606846976, (-327632257045655 : ℚ) / 1152921504606846976⟩, ⟨(-1477787265958303 : ℚ) / 576460752303423488, (-2573625677632173 : ℚ) / 1152921504606846976⟩, ⟨(-1545339734402395 : ℚ) / 576460752303423488, (-2705765979191441 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg8Trace.Q3.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
