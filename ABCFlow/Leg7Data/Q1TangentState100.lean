/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-512138771077 : ℚ) / 576460752303423488, (1024277533035 : ℚ) / 1152921504606846976⟩, ⟨(-147422644843 : ℚ) / 1152921504606846976, (147422644847 : ℚ) / 1152921504606846976⟩, ⟨(-98796616429 : ℚ) / 1152921504606846976, (49398308213 : ℚ) / 576460752303423488⟩], ![⟨(-4003184915659 : ℚ) / 576460752303423488, (8006369832305 : ℚ) / 1152921504606846976⟩, ⟨(-258432735673 : ℚ) / 288230376151711744, (1033730942687 : ℚ) / 1152921504606846976⟩, ⟨(-663769458205 : ℚ) / 1152921504606846976, (20742795569 : ℚ) / 36028797018963968⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state100, box100⟩

end ABCFlow.Leg7Tangent.Q1
