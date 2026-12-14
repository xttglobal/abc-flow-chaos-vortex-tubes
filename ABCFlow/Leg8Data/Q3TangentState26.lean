/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-1104469 : ℚ) / 576460752303423488, (2208933 : ℚ) / 1152921504606846976⟩, ⟨(-107077 : ℚ) / 72057594037927936, (856621 : ℚ) / 576460752303423488⟩, ⟨(-171209 : ℚ) / 576460752303423488, (342419 : ℚ) / 1152921504606846976⟩], ![⟨(-227451867 : ℚ) / 576460752303423488, (227451867 : ℚ) / 576460752303423488⟩, ⟨(-21866475 : ℚ) / 72057594037927936, (43732951 : ℚ) / 144115188075855872⟩, ⟨(-60690489 : ℚ) / 1152921504606846976, (60690489 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state26, box26⟩

end ABCFlow.Leg8Tangent.Q3
