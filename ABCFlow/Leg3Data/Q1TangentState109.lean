/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-68551532147 : ℚ) / 288230376151711744, (137103064761 : ℚ) / 576460752303423488⟩, ⟨(-120134882229 : ℚ) / 576460752303423488, (240269764459 : ℚ) / 1152921504606846976⟩, ⟨(-25465894155 : ℚ) / 144115188075855872, (101863576625 : ℚ) / 576460752303423488⟩], ![⟨(-1197544987685 : ℚ) / 576460752303423488, (1197544988169 : ℚ) / 576460752303423488⟩, ⟨(-1838133290635 : ℚ) / 1152921504606846976, (1838133290629 : ℚ) / 1152921504606846976⟩, ⟨(-1479940011467 : ℚ) / 1152921504606846976, (1479940011471 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state109, box109⟩

end ABCFlow.Leg3Tangent.Q1
