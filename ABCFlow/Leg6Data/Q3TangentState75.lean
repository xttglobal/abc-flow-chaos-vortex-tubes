/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-2355361411 : ℚ) / 1152921504606846976, (2355361285 : ℚ) / 1152921504606846976⟩, ⟨(-931905419 : ℚ) / 1152921504606846976, (931905423 : ℚ) / 1152921504606846976⟩, ⟨(-868535335 : ℚ) / 1152921504606846976, (434267667 : ℚ) / 576460752303423488⟩], ![⟨(-57453750509 : ℚ) / 1152921504606846976, (28726875273 : ℚ) / 576460752303423488⟩, ⟨(-7437166599 : ℚ) / 576460752303423488, (3718583299 : ℚ) / 288230376151711744⟩, ⟨(-13888041899 : ℚ) / 1152921504606846976, (13888041899 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state75, box75⟩

end ABCFlow.Leg6Tangent.Q3
