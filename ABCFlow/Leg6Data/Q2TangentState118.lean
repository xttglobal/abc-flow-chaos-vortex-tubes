/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-141558243933 : ℚ) / 288230376151711744, (283116490639 : ℚ) / 576460752303423488⟩, ⟨(-24924950557 : ℚ) / 1152921504606846976, (24924950791 : ℚ) / 1152921504606846976⟩, ⟨(-1334543369 : ℚ) / 288230376151711744, (5338173477 : ℚ) / 1152921504606846976⟩], ![⟨(-2282605163187 : ℚ) / 288230376151711744, (1141302582007 : ℚ) / 144115188075855872⟩, ⟨(-170417719631 : ℚ) / 576460752303423488, (340835439389 : ℚ) / 1152921504606846976⟩, ⟨(-4608165667 : ℚ) / 144115188075855872, (4608165667 : ℚ) / 144115188075855872⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state118, box118⟩

end ABCFlow.Leg6Tangent.Q2
