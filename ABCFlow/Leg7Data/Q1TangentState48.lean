/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-296441219 : ℚ) / 1152921504606846976, (296440383 : ℚ) / 1152921504606846976⟩, ⟨(-31367725 : ℚ) / 576460752303423488, (980241 : ℚ) / 18014398509481984⟩, ⟨(-51422589 : ℚ) / 1152921504606846976, (51422589 : ℚ) / 1152921504606846976⟩], ![⟨(-27049964501 : ℚ) / 1152921504606846976, (27049964587 : ℚ) / 1152921504606846976⟩, ⟨(-2083133059 : ℚ) / 1152921504606846976, (520783265 : ℚ) / 288230376151711744⟩, ⟨(-1109693475 : ℚ) / 1152921504606846976, (1109693475 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state48, box48⟩

end ABCFlow.Leg7Tangent.Q1
