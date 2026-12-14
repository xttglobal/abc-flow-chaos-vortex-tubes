/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-37838542307 : ℚ) / 1152921504606846976, (9459635531 : ℚ) / 288230376151711744⟩, ⟨(-29728963343 : ℚ) / 1152921504606846976, (14864481667 : ℚ) / 576460752303423488⟩, ⟨(-33177122985 : ℚ) / 1152921504606846976, (16588561497 : ℚ) / 576460752303423488⟩], ![⟨(-94626249671 : ℚ) / 288230376151711744, (94626249829 : ℚ) / 288230376151711744⟩, ⟨(-66811521147 : ℚ) / 288230376151711744, (66811521151 : ℚ) / 288230376151711744⟩, ⟨(-296629903925 : ℚ) / 1152921504606846976, (148314951963 : ℚ) / 576460752303423488⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state76, box76⟩

end ABCFlow.Leg3Tangent.Q0
