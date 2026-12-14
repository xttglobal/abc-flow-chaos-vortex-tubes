/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-467353019 : ℚ) / 1152921504606846976, (467351869 : ℚ) / 1152921504606846976⟩, ⟨(-52129703 : ℚ) / 576460752303423488, (52129691 : ℚ) / 576460752303423488⟩, ⟨(-89651933 : ℚ) / 1152921504606846976, (89651933 : ℚ) / 1152921504606846976⟩], ![⟨(-4752116443 : ℚ) / 144115188075855872, (19008465831 : ℚ) / 576460752303423488⟩, ⟨(-2538564343 : ℚ) / 1152921504606846976, (2538564345 : ℚ) / 1152921504606846976⟩, ⟨(-1531388095 : ℚ) / 1152921504606846976, (1531388095 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state50, box50⟩

end ABCFlow.Leg7Tangent.Q1
