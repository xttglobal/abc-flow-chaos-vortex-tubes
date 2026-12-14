/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State151
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box151 : Fin 2 → JetChecker.Box := ![![⟨(-2613029201351 : ℚ) / 1152921504606846976, (1306514603713 : ℚ) / 576460752303423488⟩, ⟨(-35409474569 : ℚ) / 144115188075855872, (283275796617 : ℚ) / 1152921504606846976⟩, ⟨(-16708819791 : ℚ) / 144115188075855872, (1044301237 : ℚ) / 9007199254740992⟩], ![⟨(-13557190961661 : ℚ) / 576460752303423488, (13557190958513 : ℚ) / 576460752303423488⟩, ⟨(-1816268177639 : ℚ) / 1152921504606846976, (454067044399 : ℚ) / 288230376151711744⟩, ⟨(-204735192237 : ℚ) / 288230376151711744, (818940768943 : ℚ) / 1152921504606846976⟩]]

def state151 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state151, box151⟩

end ABCFlow.Leg6Tangent.Q1
