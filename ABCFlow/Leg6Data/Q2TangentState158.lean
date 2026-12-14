/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State158
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box158 : Fin 2 → JetChecker.Box := ![![⟨(-1085158536295 : ℚ) / 288230376151711744, (2170317079265 : ℚ) / 576460752303423488⟩, ⟨(-374161993135 : ℚ) / 1152921504606846976, (187080996595 : ℚ) / 576460752303423488⟩, ⟨(-248090001741 : ℚ) / 1152921504606846976, (248090001735 : ℚ) / 1152921504606846976⟩], ![⟨(-44227912418345 : ℚ) / 1152921504606846976, (22113956213211 : ℚ) / 576460752303423488⟩, ⟨(-555294405677 : ℚ) / 288230376151711744, (1110588811371 : ℚ) / 576460752303423488⟩, ⟨(-1375013000273 : ℚ) / 1152921504606846976, (1375013000275 : ℚ) / 1152921504606846976⟩]]

def state158 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state158, box158⟩

end ABCFlow.Leg6Tangent.Q2
