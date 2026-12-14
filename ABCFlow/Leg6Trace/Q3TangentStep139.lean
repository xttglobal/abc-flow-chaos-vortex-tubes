/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState140
import ABCFlow.Leg6Data.Q3TangentState139
import ABCFlow.Leg6Trace.Q3Step139

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step139 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step139
  inputBox := box139
  outputBox := box140
  tubeBox := ![![⟨(-63626073231389 : ℚ) / 288230376151711744, (-232070560853087 : ℚ) / 1152921504606846976⟩, ⟨(336030540733543 : ℚ) / 1152921504606846976, (353676715344899 : ℚ) / 1152921504606846976⟩, ⟨(295401904794277 : ℚ) / 1152921504606846976, (349563400374397 : ℚ) / 1152921504606846976⟩], ![⟨(511035729345295 : ℚ) / 1152921504606846976, (625832562184451 : ℚ) / 1152921504606846976⟩, ⟨(-1257429201517835 : ℚ) / 1152921504606846976, (-1201135148868645 : ℚ) / 1152921504606846976⟩, ⟨(-119654468295689 : ℚ) / 288230376151711744, (-73104114336195 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step139_accepted : step139.check = true := by
  apply step139.check_of_parts ABCFlow.Leg6Trace.Q3.step139_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
