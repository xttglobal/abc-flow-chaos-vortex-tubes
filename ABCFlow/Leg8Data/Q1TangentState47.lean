/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-14922301 : ℚ) / 72057594037927936, (14922303 : ℚ) / 72057594037927936⟩, ⟨(-24923527 : ℚ) / 576460752303423488, (24923525 : ℚ) / 576460752303423488⟩, ⟨(-20328711 : ℚ) / 576460752303423488, (40657423 : ℚ) / 1152921504606846976⟩], ![⟨(-21737997841 : ℚ) / 1152921504606846976, (21737998047 : ℚ) / 1152921504606846976⟩, ⟨(-203642641 : ℚ) / 144115188075855872, (1629141133 : ℚ) / 1152921504606846976⟩, ⟨(-422961249 : ℚ) / 576460752303423488, (422961249 : ℚ) / 576460752303423488⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state47, box47⟩

end ABCFlow.Leg8Tangent.Q1
