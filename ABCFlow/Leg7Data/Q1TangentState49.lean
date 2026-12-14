/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-185724461 : ℚ) / 576460752303423488, (371447941 : ℚ) / 1152921504606846976⟩, ⟨(-80042201 : ℚ) / 1152921504606846976, (1250659 : ℚ) / 18014398509481984⟩, ⟨(-33686021 : ℚ) / 576460752303423488, (33686021 : ℚ) / 576460752303423488⟩], ![⟨(-32066437277 : ℚ) / 1152921504606846976, (16033218689 : ℚ) / 576460752303423488⟩, ⟨(-569756563 : ℚ) / 288230376151711744, (1139513127 : ℚ) / 576460752303423488⟩, ⟨(-1291575957 : ℚ) / 1152921504606846976, (1291575957 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state49, box49⟩

end ABCFlow.Leg7Tangent.Q1
