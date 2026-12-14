/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-80484539 : ℚ) / 288230376151711744, (321938153 : ℚ) / 1152921504606846976⟩, ⟨(-17448345 : ℚ) / 288230376151711744, (69793383 : ℚ) / 1152921504606846976⟩, ⟨(-29827105 : ℚ) / 576460752303423488, (59654207 : ℚ) / 1152921504606846976⟩], ![⟨(-30186316051 : ℚ) / 1152921504606846976, (30186315699 : ℚ) / 1152921504606846976⟩, ⟨(-14794373 : ℚ) / 9007199254740992, (236709967 : ℚ) / 144115188075855872⟩, ⟨(-554267867 : ℚ) / 576460752303423488, (1108535733 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state49, box49⟩

end ABCFlow.Leg2Tangent.Q3
