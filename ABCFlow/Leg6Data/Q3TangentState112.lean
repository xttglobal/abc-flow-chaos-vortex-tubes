/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-235723675737 : ℚ) / 1152921504606846976, (235723675089 : ℚ) / 1152921504606846976⟩, ⟨(-6983098279 : ℚ) / 288230376151711744, (27932393107 : ℚ) / 1152921504606846976⟩, ⟨(-823708991 : ℚ) / 1152921504606846976, (823708989 : ℚ) / 1152921504606846976⟩], ![⟨(-1915986158057 : ℚ) / 576460752303423488, (3831972315947 : ℚ) / 1152921504606846976⟩, ⟨(-109929506409 : ℚ) / 288230376151711744, (109929506399 : ℚ) / 288230376151711744⟩, ⟨(-7311680625 : ℚ) / 1152921504606846976, (456980039 : ℚ) / 72057594037927936⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state112, box112⟩

end ABCFlow.Leg6Tangent.Q3
