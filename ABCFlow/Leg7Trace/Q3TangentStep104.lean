/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState105
import ABCFlow.Leg7Data.Q3TangentState104
import ABCFlow.Leg7Trace.Q3Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-172561212891741 : ℚ) / 1152921504606846976, (-137412207159263 : ℚ) / 1152921504606846976⟩, ⟨(-912217277576813 : ℚ) / 1152921504606846976, (-797262221176293 : ℚ) / 1152921504606846976⟩, ⟨(-246050806554575 : ℚ) / 288230376151711744, (-866329895420501 : ℚ) / 1152921504606846976⟩], ![⟨(-123895346194461 : ℚ) / 288230376151711744, (-358552709243811 : ℚ) / 1152921504606846976⟩, ⟨(-3285119737787639 : ℚ) / 1152921504606846976, (-178527910047263 : ℚ) / 72057594037927936⟩, ⟨(-1713437049985585 : ℚ) / 576460752303423488, (-2994160730788169 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg7Trace.Q3.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
