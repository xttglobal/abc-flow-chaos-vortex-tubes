/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-741195 : ℚ) / 1152921504606846976, (370597 : ℚ) / 576460752303423488⟩, ⟨(-1001341 : ℚ) / 1152921504606846976, (125169 : ℚ) / 144115188075855872⟩, ⟨(-4303 : ℚ) / 18014398509481984, (275391 : ℚ) / 1152921504606846976⟩], ![⟨(-8006999 : ℚ) / 1152921504606846976, (1000875 : ℚ) / 144115188075855872⟩, ⟨(-83407 : ℚ) / 9007199254740992, (10676099 : ℚ) / 1152921504606846976⟩, ⟨(-1615581 : ℚ) / 576460752303423488, (3231161 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state17, box17⟩

end ABCFlow.Leg6Tangent.Q3
