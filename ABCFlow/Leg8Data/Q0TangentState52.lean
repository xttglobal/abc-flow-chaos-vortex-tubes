/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-768237589 : ℚ) / 1152921504606846976, (768237345 : ℚ) / 1152921504606846976⟩, ⟨(-205004605 : ℚ) / 1152921504606846976, (25625575 : ℚ) / 144115188075855872⟩, ⟨(-178978373 : ℚ) / 1152921504606846976, (44744593 : ℚ) / 288230376151711744⟩], ![⟨(-6343235727 : ℚ) / 144115188075855872, (50745887205 : ℚ) / 1152921504606846976⟩, ⟨(-49163755 : ℚ) / 18014398509481984, (3146480331 : ℚ) / 1152921504606846976⟩, ⟨(-1103325457 : ℚ) / 576460752303423488, (2206650915 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state52, box52⟩

end ABCFlow.Leg8Tangent.Q0
