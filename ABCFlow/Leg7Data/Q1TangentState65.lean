/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-1879784935 : ℚ) / 144115188075855872, (3759568627 : ℚ) / 288230376151711744⟩, ⟨(-12553383271 : ℚ) / 1152921504606846976, (1569172907 : ℚ) / 144115188075855872⟩, ⟨(-3009881793 : ℚ) / 288230376151711744, (6019763585 : ℚ) / 576460752303423488⟩], ![⟨(-274148924287 : ℚ) / 1152921504606846976, (274148924801 : ℚ) / 1152921504606846976⟩, ⟨(-102229436081 : ℚ) / 1152921504606846976, (25557359021 : ℚ) / 288230376151711744⟩, ⟨(-97469150211 : ℚ) / 1152921504606846976, (97469150215 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state65, box65⟩

end ABCFlow.Leg7Tangent.Q1
