/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-14978105895 : ℚ) / 1152921504606846976, (936131433 : ℚ) / 72057594037927936⟩, ⟨(-12511293305 : ℚ) / 1152921504606846976, (3127823323 : ℚ) / 288230376151711744⟩, ⟨(-11988046431 : ℚ) / 1152921504606846976, (5994023215 : ℚ) / 576460752303423488⟩], ![⟨(-68275227043 : ℚ) / 288230376151711744, (136550454145 : ℚ) / 576460752303423488⟩, ⟨(-101745755315 : ℚ) / 1152921504606846976, (12718219415 : ℚ) / 144115188075855872⟩, ⟨(-24229562437 : ℚ) / 288230376151711744, (48459124875 : ℚ) / 576460752303423488⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state65, box65⟩

end ABCFlow.Leg7Tangent.Q0
