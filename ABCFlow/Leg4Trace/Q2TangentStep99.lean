/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState100
import ABCFlow.Leg4Data.Q2TangentState99
import ABCFlow.Leg4Trace.Q2Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-62186194939107 : ℚ) / 288230376151711744, (-119012007836809 : ℚ) / 576460752303423488⟩, ⟨(-1232490469664973 : ℚ) / 1152921504606846976, (-150327629716545 : ℚ) / 144115188075855872⟩, ⟨(-639528522335291 : ℚ) / 576460752303423488, (-628160224252353 : ℚ) / 576460752303423488⟩], ![⟨(-808394426096711 : ℚ) / 1152921504606846976, (-194687120698857 : ℚ) / 288230376151711744⟩, ⟨(-4284023359521343 : ℚ) / 1152921504606846976, (-2075380870473811 : ℚ) / 576460752303423488⟩, ⟨(-4333404266480507 : ℚ) / 1152921504606846976, (-4225078595279835 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg4Trace.Q2.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
