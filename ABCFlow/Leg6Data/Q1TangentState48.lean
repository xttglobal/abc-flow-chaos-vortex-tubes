/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-165461029 : ℚ) / 576460752303423488, (330922057 : ℚ) / 1152921504606846976⟩, ⟨(-12704955 : ℚ) / 288230376151711744, (50819813 : ℚ) / 1152921504606846976⟩, ⟨(-71099361 : ℚ) / 576460752303423488, (142198717 : ℚ) / 1152921504606846976⟩], ![⟨(-2492126959 : ℚ) / 288230376151711744, (9968507799 : ℚ) / 1152921504606846976⟩, ⟨(-1538235407 : ℚ) / 1152921504606846976, (48069857 : ℚ) / 36028797018963968⟩, ⟨(-4415655817 : ℚ) / 1152921504606846976, (4415655823 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state48, box48⟩

end ABCFlow.Leg6Tangent.Q1
