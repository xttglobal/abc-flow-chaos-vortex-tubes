/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1173995 : ℚ) / 1152921504606846976, (73375 : ℚ) / 72057594037927936⟩, ⟨(-946555 : ℚ) / 1152921504606846976, (946535 : ℚ) / 1152921504606846976⟩, ⟨(-186393 : ℚ) / 1152921504606846976, (186395 : ℚ) / 1152921504606846976⟩], ![⟨(-260177531 : ℚ) / 1152921504606846976, (260177525 : ℚ) / 1152921504606846976⟩, ⟨(-3279299 : ℚ) / 18014398509481984, (209875141 : ℚ) / 1152921504606846976⟩, ⟨(-38933773 : ℚ) / 1152921504606846976, (9733443 : ℚ) / 288230376151711744⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state23, box23⟩

end ABCFlow.Leg7Tangent.Q0
