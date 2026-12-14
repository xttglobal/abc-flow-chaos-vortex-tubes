/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-5691515941 : ℚ) / 18014398509481984, (182128508985 : ℚ) / 576460752303423488⟩, ⟨(-50103095095 : ℚ) / 288230376151711744, (200412380369 : ℚ) / 1152921504606846976⟩, ⟨(-95495798431 : ℚ) / 1152921504606846976, (95495798433 : ℚ) / 1152921504606846976⟩], ![⟨(-411185936815 : ℚ) / 144115188075855872, (3289487494763 : ℚ) / 1152921504606846976⟩, ⟨(-1555638604653 : ℚ) / 1152921504606846976, (777819302323 : ℚ) / 576460752303423488⟩, ⟨(-43727547267 : ℚ) / 72057594037927936, (699640756271 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state105, box105⟩

end ABCFlow.Leg3Tangent.Q2
