/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-602194909 : ℚ) / 1152921504606846976, (602195235 : ℚ) / 1152921504606846976⟩, ⟨(-38883495 : ℚ) / 288230376151711744, (155533985 : ℚ) / 1152921504606846976⟩, ⟨(-135614615 : ℚ) / 1152921504606846976, (135614613 : ℚ) / 1152921504606846976⟩], ![⟨(-49942402959 : ℚ) / 1152921504606846976, (24971201089 : ℚ) / 576460752303423488⟩, ⟨(-2923181681 : ℚ) / 1152921504606846976, (2923181663 : ℚ) / 1152921504606846976⟩, ⟨(-1013361855 : ℚ) / 576460752303423488, (1013361855 : ℚ) / 576460752303423488⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state52, box52⟩

end ABCFlow.Leg3Tangent.Q3
