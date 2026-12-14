/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-298618741 : ℚ) / 1152921504606846976, (74654653 : ℚ) / 288230376151711744⟩, ⟨(-63466145 : ℚ) / 1152921504606846976, (15866535 : ℚ) / 288230376151711744⟩, ⟨(-26596545 : ℚ) / 576460752303423488, (26596545 : ℚ) / 576460752303423488⟩], ![⟨(-25740860571 : ℚ) / 1152921504606846976, (201100479 : ℚ) / 9007199254740992⟩, ⟨(-886206559 : ℚ) / 576460752303423488, (1772413133 : ℚ) / 1152921504606846976⟩, ⟨(-981293615 : ℚ) / 1152921504606846976, (61330851 : ℚ) / 72057594037927936⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state48, box48⟩

end ABCFlow.Leg8Tangent.Q0
