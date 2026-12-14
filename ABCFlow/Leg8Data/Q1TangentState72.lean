/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-24024043555 : ℚ) / 1152921504606846976, (24024043631 : ℚ) / 1152921504606846976⟩, ⟨(-36419699703 : ℚ) / 1152921504606846976, (18209849853 : ℚ) / 576460752303423488⟩, ⟨(-28081800837 : ℚ) / 1152921504606846976, (28081800837 : ℚ) / 1152921504606846976⟩], ![⟨(-227288806227 : ℚ) / 1152921504606846976, (227288806755 : ℚ) / 1152921504606846976⟩, ⟨(-265581042429 : ℚ) / 1152921504606846976, (265581042431 : ℚ) / 1152921504606846976⟩, ⟨(-25434626213 : ℚ) / 144115188075855872, (203477009711 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state72, box72⟩

end ABCFlow.Leg8Tangent.Q1
