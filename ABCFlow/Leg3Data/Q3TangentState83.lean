/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-63198277469 : ℚ) / 576460752303423488, (7899784711 : ℚ) / 72057594037927936⟩, ⟨(-25568977853 : ℚ) / 576460752303423488, (51137955715 : ℚ) / 1152921504606846976⟩, ⟨(-27085950221 : ℚ) / 576460752303423488, (54171900429 : ℚ) / 1152921504606846976⟩], ![⟨(-74759679221 : ℚ) / 72057594037927936, (598077433217 : ℚ) / 576460752303423488⟩, ⟨(-458894648327 : ℚ) / 1152921504606846976, (458894648335 : ℚ) / 1152921504606846976⟩, ⟨(-121372429323 : ℚ) / 288230376151711744, (485489717267 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state83, box83⟩

end ABCFlow.Leg3Tangent.Q3
