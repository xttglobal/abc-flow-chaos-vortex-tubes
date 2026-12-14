/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-7880633155 : ℚ) / 1152921504606846976, (7880633097 : ℚ) / 1152921504606846976⟩, ⟨(-1222120393 : ℚ) / 144115188075855872, (9776963247 : ℚ) / 1152921504606846976⟩, ⟨(-454308277 : ℚ) / 1152921504606846976, (454308271 : ℚ) / 1152921504606846976⟩], ![⟨(-144131165471 : ℚ) / 1152921504606846976, (144131165415 : ℚ) / 1152921504606846976⟩, ⟨(-156308521241 : ℚ) / 1152921504606846976, (156308521239 : ℚ) / 1152921504606846976⟩, ⟨(-7299480543 : ℚ) / 1152921504606846976, (1824870135 : ℚ) / 288230376151711744⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state92, box92⟩

end ABCFlow.Leg6Tangent.Q0
