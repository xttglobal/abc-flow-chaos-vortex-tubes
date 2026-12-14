/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-828637 : ℚ) / 1152921504606846976, (207161 : ℚ) / 288230376151711744⟩, ⟨(-667917 : ℚ) / 1152921504606846976, (667901 : ℚ) / 1152921504606846976⟩, ⟨(-139781 : ℚ) / 1152921504606846976, (139783 : ℚ) / 1152921504606846976⟩], ![⟨(-92769861 : ℚ) / 576460752303423488, (46384929 : ℚ) / 288230376151711744⟩, ⟨(-149662639 : ℚ) / 1152921504606846976, (37415661 : ℚ) / 288230376151711744⟩, ⟨(-29948139 : ℚ) / 1152921504606846976, (29948139 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state21, box21⟩

end ABCFlow.Leg7Tangent.Q0
