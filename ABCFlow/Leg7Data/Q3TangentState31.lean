/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-2961215 : ℚ) / 576460752303423488, (5922425 : ℚ) / 1152921504606846976⟩, ⟨(-2029841 : ℚ) / 576460752303423488, (1014919 : ℚ) / 288230376151711744⟩, ⟨(-1064309 : ℚ) / 1152921504606846976, (266077 : ℚ) / 288230376151711744⟩], ![⟨(-570610219 : ℚ) / 576460752303423488, (285305115 : ℚ) / 288230376151711744⟩, ⟨(-92299595 : ℚ) / 144115188075855872, (738396773 : ℚ) / 1152921504606846976⟩, ⟨(-2307069 : ℚ) / 18014398509481984, (2307069 : ℚ) / 18014398509481984⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state31, box31⟩

end ABCFlow.Leg7Tangent.Q3
