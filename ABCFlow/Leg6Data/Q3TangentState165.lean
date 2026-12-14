/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State165
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box165 : Fin 2 → JetChecker.Box := ![![⟨(-2696183338255 : ℚ) / 1152921504606846976, (337022916977 : ℚ) / 144115188075855872⟩, ⟨(-232446349639 : ℚ) / 288230376151711744, (464892699283 : ℚ) / 576460752303423488⟩, ⟨(-189927936857 : ℚ) / 576460752303423488, (189927936859 : ℚ) / 576460752303423488⟩], ![⟨(-26591083568383 : ℚ) / 1152921504606846976, (26591083567837 : ℚ) / 1152921504606846976⟩, ⟨(-5043382059449 : ℚ) / 1152921504606846976, (630422757429 : ℚ) / 144115188075855872⟩, ⟨(-473383437887 : ℚ) / 288230376151711744, (1893533751547 : ℚ) / 1152921504606846976⟩]]

def state165 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state165, box165⟩

end ABCFlow.Leg6Tangent.Q3
