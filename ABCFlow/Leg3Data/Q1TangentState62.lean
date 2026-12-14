/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-102250719 : ℚ) / 18014398509481984, (6544047563 : ℚ) / 1152921504606846976⟩, ⟨(-3808348469 : ℚ) / 1152921504606846976, (3808348467 : ℚ) / 1152921504606846976⟩, ⟨(-279378499 : ℚ) / 72057594037927936, (279378499 : ℚ) / 72057594037927936⟩], ![⟨(-47692546033 : ℚ) / 288230376151711744, (190770185719 : ℚ) / 1152921504606846976⟩, ⟨(-9637161283 : ℚ) / 288230376151711744, (38548645135 : ℚ) / 1152921504606846976⟩, ⟨(-22299539919 : ℚ) / 576460752303423488, (44599079835 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state62, box62⟩

end ABCFlow.Leg3Tangent.Q1
