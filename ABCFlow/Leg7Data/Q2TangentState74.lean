/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-36428081849 : ℚ) / 1152921504606846976, (18214041557 : ℚ) / 576460752303423488⟩, ⟨(-24730218125 : ℚ) / 576460752303423488, (49460436265 : ℚ) / 1152921504606846976⟩, ⟨(-37667829711 : ℚ) / 1152921504606846976, (2354239357 : ℚ) / 72057594037927936⟩], ![⟨(-84857453495 : ℚ) / 288230376151711744, (331474429 : ℚ) / 1125899906842624⟩, ⟨(-95207585059 : ℚ) / 288230376151711744, (380830340255 : ℚ) / 1152921504606846976⟩, ⟨(-144124280647 : ℚ) / 576460752303423488, (36031070163 : ℚ) / 144115188075855872⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state74, box74⟩

end ABCFlow.Leg7Tangent.Q2
