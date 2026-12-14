/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState53
import ABCFlow.Leg8Data.Q0TangentState52
import ABCFlow.Leg8Trace.Q0Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(262938119400001 : ℚ) / 1152921504606846976, (306642656176099 : ℚ) / 1152921504606846976⟩, ⟨(-61403494691747 : ℚ) / 288230376151711744, (-51588002463769 : ℚ) / 288230376151711744⟩, ⟨(48634815227711 : ℚ) / 288230376151711744, (228944075503279 : ℚ) / 1152921504606846976⟩], ![⟨(1327582546323839 : ℚ) / 1152921504606846976, (24346890135075 : ℚ) / 18014398509481984⟩, ⟨(-429877226745979 : ℚ) / 288230376151711744, (-190613789011459 : ℚ) / 144115188075855872⟩, ⟨(704025139186267 : ℚ) / 1152921504606846976, (463110202435371 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg8Trace.Q0.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
