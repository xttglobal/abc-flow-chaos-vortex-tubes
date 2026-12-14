/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-11053583 : ℚ) / 72057594037927936, (44214337 : ℚ) / 288230376151711744⟩, ⟨(-17496759 : ℚ) / 576460752303423488, (34993513 : ℚ) / 1152921504606846976⟩, ⟨(-28701251 : ℚ) / 1152921504606846976, (14350625 : ℚ) / 576460752303423488⟩], ![⟨(-83387599 : ℚ) / 4503599627370496, (21347225391 : ℚ) / 1152921504606846976⟩, ⟨(-747439333 : ℚ) / 576460752303423488, (747439331 : ℚ) / 576460752303423488⟩, ⟨(-379230493 : ℚ) / 576460752303423488, (379230493 : ℚ) / 576460752303423488⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state47, box47⟩

end ABCFlow.Leg4Tangent.Q2
