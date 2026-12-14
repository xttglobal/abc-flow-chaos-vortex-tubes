/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-186695 : ℚ) / 36028797018963968, (5974275 : ℚ) / 1152921504606846976⟩, ⟨(-3513395 : ℚ) / 1152921504606846976, (219589 : ℚ) / 72057594037927936⟩, ⟨(-503633 : ℚ) / 576460752303423488, (1007267 : ℚ) / 1152921504606846976⟩], ![⟨(-1378096799 : ℚ) / 1152921504606846976, (1378096751 : ℚ) / 1152921504606846976⟩, ⟨(-739296699 : ℚ) / 1152921504606846976, (739296667 : ℚ) / 1152921504606846976⟩, ⟨(-149850063 : ℚ) / 1152921504606846976, (149850063 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state32, box32⟩

end ABCFlow.Leg4Tangent.Q1
