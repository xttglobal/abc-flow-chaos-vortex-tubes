/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-524043 : ℚ) / 288230376151711744, (262023 : ℚ) / 144115188075855872⟩, ⟨(-411841 : ℚ) / 288230376151711744, (205923 : ℚ) / 144115188075855872⟩, ⟨(-337059 : ℚ) / 1152921504606846976, (337059 : ℚ) / 1152921504606846976⟩], ![⟨(-112803673 : ℚ) / 288230376151711744, (28200919 : ℚ) / 72057594037927936⟩, ⟨(-176296191 : ℚ) / 576460752303423488, (352592399 : ℚ) / 1152921504606846976⟩, ⟨(-16089995 : ℚ) / 288230376151711744, (16089995 : ℚ) / 288230376151711744⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state26, box26⟩

end ABCFlow.Leg7Tangent.Q2
