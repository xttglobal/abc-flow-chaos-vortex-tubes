/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-15141199 : ℚ) / 1152921504606846976, (3785299 : ℚ) / 288230376151711744⟩, ⟨(-1123639 : ℚ) / 144115188075855872, (8989111 : ℚ) / 1152921504606846976⟩, ⟨(-5495689 : ℚ) / 1152921504606846976, (5495689 : ℚ) / 1152921504606846976⟩], ![⟨(-120836737 : ℚ) / 576460752303423488, (30209181 : ℚ) / 144115188075855872⟩, ⟨(-151713573 : ℚ) / 1152921504606846976, (18964195 : ℚ) / 144115188075855872⟩, ⟨(-26754159 : ℚ) / 288230376151711744, (53508317 : ℚ) / 576460752303423488⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state26, box26⟩

end ABCFlow.Leg6Tangent.Q0
