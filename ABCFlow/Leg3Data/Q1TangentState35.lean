/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-3335057 : ℚ) / 288230376151711744, (13340269 : ℚ) / 1152921504606846976⟩, ⟨(-5714901 : ℚ) / 1152921504606846976, (2857449 : ℚ) / 576460752303423488⟩, ⟨(-1043929 : ℚ) / 576460752303423488, (1043929 : ℚ) / 576460752303423488⟩], ![⟨(-161648757 : ℚ) / 72057594037927936, (646595037 : ℚ) / 288230376151711744⟩, ⟨(-115895469 : ℚ) / 144115188075855872, (927163761 : ℚ) / 1152921504606846976⟩, ⟨(-54855409 : ℚ) / 288230376151711744, (109710817 : ℚ) / 576460752303423488⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state35, box35⟩

end ABCFlow.Leg3Tangent.Q1
