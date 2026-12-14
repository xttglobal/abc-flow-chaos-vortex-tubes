/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-149373259 : ℚ) / 576460752303423488, (74686639 : ℚ) / 288230376151711744⟩, ⟨(-15874335 : ℚ) / 288230376151711744, (63497335 : ℚ) / 1152921504606846976⟩, ⟨(-53213285 : ℚ) / 1152921504606846976, (26606643 : ℚ) / 576460752303423488⟩], ![⟨(-25753125853 : ℚ) / 1152921504606846976, (25753126095 : ℚ) / 1152921504606846976⟩, ⟨(-221894897 : ℚ) / 144115188075855872, (1775159181 : ℚ) / 1152921504606846976⟩, ⟨(-982649659 : ℚ) / 1152921504606846976, (982649659 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state48, box48⟩

end ABCFlow.Leg8Tangent.Q1
