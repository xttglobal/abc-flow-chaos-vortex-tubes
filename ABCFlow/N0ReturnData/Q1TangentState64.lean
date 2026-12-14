/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-10685801701 : ℚ) / 1152921504606846976, (10685802671 : ℚ) / 1152921504606846976⟩, ⟨(-9025759007 : ℚ) / 1152921504606846976, (9025759015 : ℚ) / 1152921504606846976⟩, ⟨(-8542398665 : ℚ) / 1152921504606846976, (1067799833 : ℚ) / 144115188075855872⟩], ![⟨(-205893163473 : ℚ) / 1152921504606846976, (12868322797 : ℚ) / 72057594037927936⟩, ⟨(-74353967097 : ℚ) / 1152921504606846976, (74353967101 : ℚ) / 1152921504606846976⟩, ⟨(-69952014363 : ℚ) / 1152921504606846976, (69952014365 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state64, box64⟩

end ABCFlow.N0ReturnTangent.Q1
