/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-9607505 : ℚ) / 72057594037927936, (76860067 : ℚ) / 576460752303423488⟩, ⟨(-32204425 : ℚ) / 1152921504606846976, (8051109 : ℚ) / 288230376151711744⟩, ⟨(-24496753 : ℚ) / 1152921504606846976, (12248377 : ℚ) / 576460752303423488⟩], ![⟨(-15499357399 : ℚ) / 1152921504606846976, (968709843 : ℚ) / 72057594037927936⟩, ⟨(-356108929 : ℚ) / 288230376151711744, (356108931 : ℚ) / 288230376151711744⟩, ⟨(-654301689 : ℚ) / 1152921504606846976, (327150845 : ℚ) / 576460752303423488⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state45, box45⟩

end ABCFlow.Leg8Tangent.Q3
