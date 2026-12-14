/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-7458011 : ℚ) / 36028797018963968, (238656241 : ℚ) / 1152921504606846976⟩, ⟨(-24909209 : ℚ) / 576460752303423488, (24909207 : ℚ) / 576460752303423488⟩, ⟨(-2540023 : ℚ) / 72057594037927936, (40640367 : ℚ) / 1152921504606846976⟩], ![⟨(-21727886483 : ℚ) / 1152921504606846976, (21727887115 : ℚ) / 1152921504606846976⟩, ⟨(-1626563293 : ℚ) / 1152921504606846976, (1626563309 : ℚ) / 1152921504606846976⟩, ⟨(-844721203 : ℚ) / 1152921504606846976, (211180301 : ℚ) / 288230376151711744⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state47, box47⟩

end ABCFlow.Leg8Tangent.Q0
