/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-769390908541 : ℚ) / 1152921504606846976, (769390915801 : ℚ) / 1152921504606846976⟩, ⟨(-12214771797 : ℚ) / 288230376151711744, (6107385921 : ℚ) / 144115188075855872⟩, ⟨(-4178464761 : ℚ) / 144115188075855872, (33427718089 : ℚ) / 1152921504606846976⟩], ![⟨(-12128693203523 : ℚ) / 1152921504606846976, (12128693207853 : ℚ) / 1152921504606846976⟩, ⟨(-452615143611 : ℚ) / 1152921504606846976, (452615143711 : ℚ) / 1152921504606846976⟩, ⟨(-107849296765 : ℚ) / 576460752303423488, (215698593531 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state125, box125⟩

end ABCFlow.Leg6Tangent.Q2
