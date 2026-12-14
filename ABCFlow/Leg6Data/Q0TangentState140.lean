/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State140
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box140 : Fin 2 → JetChecker.Box := ![![⟨(-144725510621 : ℚ) / 288230376151711744, (4522672221 : ℚ) / 9007199254740992⟩, ⟨(-155334475503 : ℚ) / 1152921504606846976, (77667237817 : ℚ) / 576460752303423488⟩, ⟨(-200509672279 : ℚ) / 1152921504606846976, (100254836145 : ℚ) / 576460752303423488⟩], ![⟨(-818568843313 : ℚ) / 144115188075855872, (1637137686547 : ℚ) / 288230376151711744⟩, ⟨(-1096062867187 : ℚ) / 1152921504606846976, (1096062867183 : ℚ) / 1152921504606846976⟩, ⟨(-1258078062267 : ℚ) / 1152921504606846976, (157259757783 : ℚ) / 144115188075855872⟩]]

def state140 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state140, box140⟩

end ABCFlow.Leg6Tangent.Q0
