/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State179
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box179 : Fin 2 → JetChecker.Box := ![![⟨(-2823628449745 : ℚ) / 576460752303423488, (5647256901641 : ℚ) / 1152921504606846976⟩, ⟨(-2659411143193 : ℚ) / 1152921504606846976, (1329705571613 : ℚ) / 576460752303423488⟩, ⟨(-38873178221 : ℚ) / 18014398509481984, (1243941703091 : ℚ) / 576460752303423488⟩], ![⟨(-2039662071427 : ℚ) / 72057594037927936, (32634593142459 : ℚ) / 1152921504606846976⟩, ⟨(-3330495778539 : ℚ) / 288230376151711744, (13321983114153 : ℚ) / 1152921504606846976⟩, ⟨(-3051370127535 : ℚ) / 288230376151711744, (12205480510135 : ℚ) / 1152921504606846976⟩]]

def state179 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state179, box179⟩

end ABCFlow.Leg6Tangent.Q0
