/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-99302199 : ℚ) / 1152921504606846976, (99302139 : ℚ) / 1152921504606846976⟩, ⟨(-2822641 : ℚ) / 144115188075855872, (5645281 : ℚ) / 288230376151711744⟩, ⟨(-3805011 : ℚ) / 288230376151711744, (3805011 : ℚ) / 288230376151711744⟩], ![⟨(-1376665785 : ℚ) / 144115188075855872, (11013326615 : ℚ) / 1152921504606846976⟩, ⟨(-656650779 : ℚ) / 576460752303423488, (1313301579 : ℚ) / 1152921504606846976⟩, ⟨(-65148593 : ℚ) / 144115188075855872, (521188745 : ℚ) / 1152921504606846976⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state43, box43⟩

end ABCFlow.Leg8Tangent.Q0
