/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State158
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box158 : Fin 2 → JetChecker.Box := ![![⟨(-2156031956979 : ℚ) / 576460752303423488, (1078015981121 : ℚ) / 288230376151711744⟩, ⟨(-93057444739 : ℚ) / 288230376151711744, (372229779017 : ℚ) / 1152921504606846976⟩, ⟨(-246594737863 : ℚ) / 1152921504606846976, (61648684467 : ℚ) / 288230376151711744⟩], ![⟨(-2742945130357 : ℚ) / 72057594037927936, (43887122083859 : ℚ) / 1152921504606846976⟩, ⟨(-1101581281087 : ℚ) / 576460752303423488, (2203162562171 : ℚ) / 1152921504606846976⟩, ⟨(-1362333198597 : ℚ) / 1152921504606846976, (1362333198593 : ℚ) / 1152921504606846976⟩]]

def state158 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state158, box158⟩

end ABCFlow.Leg6Tangent.Q0
