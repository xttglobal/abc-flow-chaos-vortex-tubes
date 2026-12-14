/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-1026548058323 : ℚ) / 1152921504606846976, (1026548058049 : ℚ) / 1152921504606846976⟩, ⟨(-253141839711 : ℚ) / 288230376151711744, (1012567358857 : ℚ) / 1152921504606846976⟩, ⟨(-635380774033 : ℚ) / 1152921504606846976, (635380774037 : ℚ) / 1152921504606846976⟩], ![⟨(-6832666144723 : ℚ) / 1152921504606846976, (1708166536409 : ℚ) / 288230376151711744⟩, ⟨(-1603375196851 : ℚ) / 288230376151711744, (3206750393719 : ℚ) / 576460752303423488⟩, ⟨(-492883714581 : ℚ) / 144115188075855872, (3943069716705 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state116, box116⟩

end ABCFlow.Leg7Tangent.Q3
