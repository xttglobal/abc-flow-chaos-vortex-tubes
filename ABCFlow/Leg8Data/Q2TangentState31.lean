/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-764255 : ℚ) / 144115188075855872, (6114023 : ℚ) / 1152921504606846976⟩, ⟨(-999119 : ℚ) / 288230376151711744, (3996459 : ℚ) / 1152921504606846976⟩, ⟨(-1061981 : ℚ) / 1152921504606846976, (265495 : ℚ) / 288230376151711744⟩], ![⟨(-1119071465 : ℚ) / 1152921504606846976, (1119071467 : ℚ) / 1152921504606846976⟩, ⟨(-682094291 : ℚ) / 1152921504606846976, (170523567 : ℚ) / 288230376151711744⟩, ⟨(-132930099 : ℚ) / 1152921504606846976, (33232525 : ℚ) / 288230376151711744⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state31, box31⟩

end ABCFlow.Leg8Tangent.Q2
