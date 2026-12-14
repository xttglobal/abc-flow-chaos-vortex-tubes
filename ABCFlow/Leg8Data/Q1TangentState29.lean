/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-507961 : ℚ) / 144115188075855872, (4063693 : ℚ) / 1152921504606846976⟩, ⟨(-2891275 : ℚ) / 1152921504606846976, (2891271 : ℚ) / 1152921504606846976⟩, ⟨(-167971 : ℚ) / 288230376151711744, (167971 : ℚ) / 288230376151711744⟩], ![⟨(-393688541 : ℚ) / 576460752303423488, (787377093 : ℚ) / 1152921504606846976⟩, ⟨(-134901647 : ℚ) / 288230376151711744, (134901649 : ℚ) / 288230376151711744⟩, ⟨(-49179689 : ℚ) / 576460752303423488, (49179689 : ℚ) / 576460752303423488⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state29, box29⟩

end ABCFlow.Leg8Tangent.Q1
