/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-26317005 : ℚ) / 1152921504606846976, (13158509 : ℚ) / 576460752303423488⟩, ⟨(-9409695 : ℚ) / 1152921504606846976, (2352427 : ℚ) / 288230376151711744⟩, ⟨(-4042001 : ℚ) / 1152921504606846976, (4042001 : ℚ) / 1152921504606846976⟩], ![⟨(-477461985 : ℚ) / 144115188075855872, (1909847953 : ℚ) / 576460752303423488⟩, ⟨(-1057781771 : ℚ) / 1152921504606846976, (264445445 : ℚ) / 288230376151711744⟩, ⟨(-4416093 : ℚ) / 18014398509481984, (282629951 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state37, box37⟩

end ABCFlow.Leg8Tangent.Q3
