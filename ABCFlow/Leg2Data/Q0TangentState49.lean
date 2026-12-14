/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-321530253 : ℚ) / 1152921504606846976, (321530107 : ℚ) / 1152921504606846976⟩, ⟨(-136161 : ℚ) / 2251799813685248, (17428605 : ℚ) / 288230376151711744⟩, ⟨(-59598397 : ℚ) / 1152921504606846976, (29799199 : ℚ) / 576460752303423488⟩], ![⟨(-15071693499 : ℚ) / 576460752303423488, (15071693553 : ℚ) / 576460752303423488⟩, ⟨(-1885242797 : ℚ) / 1152921504606846976, (1885242795 : ℚ) / 1152921504606846976⟩, ⟨(-1104115231 : ℚ) / 1152921504606846976, (1104115229 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state49, box49⟩

end ABCFlow.Leg2Tangent.Q0
