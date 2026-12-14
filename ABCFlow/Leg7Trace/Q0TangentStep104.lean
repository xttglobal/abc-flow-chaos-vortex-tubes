/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState105
import ABCFlow.Leg7Data.Q0TangentState104
import ABCFlow.Leg7Trace.Q0Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-85539189293877 : ℚ) / 576460752303423488, (-68041456358835 : ℚ) / 576460752303423488⟩, ⟨(-453132042902401 : ℚ) / 576460752303423488, (-791860874681841 : ℚ) / 1152921504606846976⟩, ⟨(-122247615074837 : ℚ) / 144115188075855872, (-430312234341105 : ℚ) / 576460752303423488⟩], ![⟨(-241113748178347 : ℚ) / 576460752303423488, (-173720450303161 : ℚ) / 576460752303423488⟩, ⟨(-804947107280517 : ℚ) / 288230376151711744, (-2798847788607823 : ℚ) / 1152921504606846976⟩, ⟨(-3357749118111503 : ℚ) / 1152921504606846976, (-2932815120390245 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg7Trace.Q0.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
