/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State133
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box133 : Fin 2 → JetChecker.Box := ![![⟨(-414276609387 : ℚ) / 1152921504606846976, (51784576479 : ℚ) / 144115188075855872⟩, ⟨(-136891482467 : ℚ) / 1152921504606846976, (17111435339 : ℚ) / 144115188075855872⟩, ⟨(-42469116707 : ℚ) / 576460752303423488, (84938233419 : ℚ) / 1152921504606846976⟩], ![⟨(-1475632528465 : ℚ) / 288230376151711744, (5902530113475 : ℚ) / 1152921504606846976⟩, ⟨(-1093781894663 : ℚ) / 1152921504606846976, (546890947329 : ℚ) / 576460752303423488⟩, ⟨(-133323136153 : ℚ) / 288230376151711744, (266646272305 : ℚ) / 576460752303423488⟩]]

def state133 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state133, box133⟩

end ABCFlow.Leg6Tangent.Q0
