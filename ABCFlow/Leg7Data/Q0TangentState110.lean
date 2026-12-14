/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-7554019699 : ℚ) / 18014398509481984, (483457258795 : ℚ) / 1152921504606846976⟩, ⟨(-432622480445 : ℚ) / 1152921504606846976, (432622480445 : ℚ) / 1152921504606846976⟩, ⟨(-92312303639 : ℚ) / 288230376151711744, (92312303635 : ℚ) / 288230376151711744⟩], ![⟨(-222991792199 : ℚ) / 72057594037927936, (3567868675305 : ℚ) / 1152921504606846976⟩, ⟨(-704417541343 : ℚ) / 288230376151711744, (2817670165349 : ℚ) / 1152921504606846976⟩, ⟨(-2282010949009 : ℚ) / 1152921504606846976, (570502737259 : ℚ) / 288230376151711744⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state110, box110⟩

end ABCFlow.Leg7Tangent.Q0
