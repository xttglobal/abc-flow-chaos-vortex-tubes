/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-480611531983 : ℚ) / 1152921504606846976, (480611532509 : ℚ) / 1152921504606846976⟩, ⟨(-89237227261 : ℚ) / 1152921504606846976, (89237227267 : ℚ) / 1152921504606846976⟩, ⟨(-52777008051 : ℚ) / 1152921504606846976, (3298563003 : ℚ) / 72057594037927936⟩], ![⟨(-3624367245755 : ℚ) / 1152921504606846976, (3624367246613 : ℚ) / 1152921504606846976⟩, ⟨(-322352944465 : ℚ) / 576460752303423488, (644705888923 : ℚ) / 1152921504606846976⟩, ⟨(-380234617643 : ℚ) / 1152921504606846976, (23764663603 : ℚ) / 72057594037927936⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state90, box90⟩

end ABCFlow.Leg8Tangent.Q3
