/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-5225478027 : ℚ) / 288230376151711744, (10450957051 : ℚ) / 576460752303423488⟩, ⟨(-7546191197 : ℚ) / 288230376151711744, (30184764799 : ℚ) / 1152921504606846976⟩, ⟨(-6480722557 : ℚ) / 288230376151711744, (12961445115 : ℚ) / 576460752303423488⟩], ![⟨(-255948704701 : ℚ) / 1152921504606846976, (255948706767 : ℚ) / 1152921504606846976⟩, ⟨(-233961286645 : ℚ) / 1152921504606846976, (116980643329 : ℚ) / 576460752303423488⟩, ⟨(-199678042887 : ℚ) / 1152921504606846976, (199678042893 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state70, box70⟩

end ABCFlow.Leg7Tangent.Q2
