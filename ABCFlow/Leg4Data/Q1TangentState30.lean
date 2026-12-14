/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-1896411 : ℚ) / 576460752303423488, (1896423 : ℚ) / 576460752303423488⟩, ⟨(-2583205 : ℚ) / 1152921504606846976, (40363 : ℚ) / 18014398509481984⟩, ⟨(-640539 : ℚ) / 1152921504606846976, (640541 : ℚ) / 1152921504606846976⟩], ![⟨(-233123403 : ℚ) / 288230376151711744, (466246789 : ℚ) / 576460752303423488⟩, ⟨(-150529855 : ℚ) / 288230376151711744, (301059695 : ℚ) / 576460752303423488⟩, ⟨(-112799513 : ℚ) / 1152921504606846976, (112799513 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state30, box30⟩

end ABCFlow.Leg4Tangent.Q1
