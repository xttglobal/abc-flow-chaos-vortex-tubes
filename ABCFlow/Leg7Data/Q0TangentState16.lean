/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-414621 : ℚ) / 1152921504606846976, (414629 : ℚ) / 1152921504606846976⟩, ⟨(-73489 : ℚ) / 288230376151711744, (146973 : ℚ) / 576460752303423488⟩, ⟨(-1659 : ℚ) / 18014398509481984, (53087 : ℚ) / 576460752303423488⟩], ![⟨(-5905717 : ℚ) / 72057594037927936, (94491465 : ℚ) / 1152921504606846976⟩, ⟨(-67073485 : ℚ) / 1152921504606846976, (67073489 : ℚ) / 1152921504606846976⟩, ⟨(-24173173 : ℚ) / 1152921504606846976, (24173173 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state16, box16⟩

end ABCFlow.Leg7Tangent.Q0
