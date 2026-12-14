/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-11249657431 : ℚ) / 1152921504606846976, (1406207603 : ℚ) / 144115188075855872⟩, ⟨(-6677335423 : ℚ) / 1152921504606846976, (6677335433 : ℚ) / 1152921504606846976⟩, ⟨(-7876114223 : ℚ) / 1152921504606846976, (7876114225 : ℚ) / 1152921504606846976⟩], ![⟨(-127494825729 : ℚ) / 576460752303423488, (127494827487 : ℚ) / 576460752303423488⟩, ⟨(-28854731305 : ℚ) / 576460752303423488, (57709462617 : ℚ) / 1152921504606846976⟩, ⟨(-33580359755 : ℚ) / 576460752303423488, (67160719511 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state63, box63⟩

end ABCFlow.Leg7Tangent.Q2
