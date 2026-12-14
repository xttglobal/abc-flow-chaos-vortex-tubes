/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-527961 : ℚ) / 144115188075855872, (4223687 : ℚ) / 1152921504606846976⟩, ⟨(-3580455 : ℚ) / 1152921504606846976, (1790227 : ℚ) / 576460752303423488⟩, ⟨(-667207 : ℚ) / 576460752303423488, (1334413 : ℚ) / 1152921504606846976⟩], ![⟨(-27168341 : ℚ) / 576460752303423488, (54336669 : ℚ) / 1152921504606846976⟩, ⟨(-22957345 : ℚ) / 576460752303423488, (45914677 : ℚ) / 1152921504606846976⟩, ⟨(-9818085 : ℚ) / 576460752303423488, (19636169 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state22, box22⟩

end ABCFlow.Leg6Tangent.Q0
