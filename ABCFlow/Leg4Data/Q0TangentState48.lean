/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-220242099 : ℚ) / 1152921504606846976, (55060447 : ℚ) / 288230376151711744⟩, ⟨(-22004585 : ℚ) / 576460752303423488, (22004577 : ℚ) / 576460752303423488⟩, ⟨(-37197397 : ℚ) / 1152921504606846976, (37197397 : ℚ) / 1152921504606846976⟩], ![⟨(-25250276013 : ℚ) / 1152921504606846976, (6312568967 : ℚ) / 288230376151711744⟩, ⟨(-800996901 : ℚ) / 576460752303423488, (800996899 : ℚ) / 576460752303423488⟩, ⟨(-216665931 : ℚ) / 288230376151711744, (216665931 : ℚ) / 288230376151711744⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state48, box48⟩

end ABCFlow.Leg4Tangent.Q0
