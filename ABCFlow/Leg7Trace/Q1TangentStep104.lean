/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState105
import ABCFlow.Leg7Data.Q1TangentState104
import ABCFlow.Leg7Trace.Q1Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-171569175260835 : ℚ) / 1152921504606846976, (-17065345650093 : ℚ) / 144115188075855872⟩, ⟨(-454116593581711 : ℚ) / 576460752303423488, (-396823463186397 : ℚ) / 576460752303423488⟩, ⟨(-122504896956687 : ℚ) / 144115188075855872, (-215627782478769 : ℚ) / 288230376151711744⟩], ![⟨(-486647531244005 : ℚ) / 1152921504606846976, (-87778941331155 : ℚ) / 288230376151711744⟩, ⟨(-3241433898698733 : ℚ) / 1152921504606846976, (-2817927160357569 : ℚ) / 1152921504606846976⟩, ⟨(-422581668194115 : ℚ) / 144115188075855872, (-184571043337517 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg7Trace.Q1.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
