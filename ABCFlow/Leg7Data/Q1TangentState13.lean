/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-259163 : ℚ) / 1152921504606846976, (32395 : ℚ) / 144115188075855872⟩, ⟨(-182439 : ℚ) / 1152921504606846976, (91217 : ℚ) / 576460752303423488⟩, ⟨(-107847 : ℚ) / 1152921504606846976, (26961 : ℚ) / 288230376151711744⟩], ![⟨(-14771809 : ℚ) / 288230376151711744, (59087237 : ℚ) / 1152921504606846976⟩, ⟨(-41700979 : ℚ) / 1152921504606846976, (41700977 : ℚ) / 1152921504606846976⟩, ⟨(-6177211 : ℚ) / 288230376151711744, (24708843 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state13, box13⟩

end ABCFlow.Leg7Tangent.Q1
