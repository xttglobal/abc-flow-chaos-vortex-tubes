/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-555317927413 : ℚ) / 1152921504606846976, (555317927103 : ℚ) / 1152921504606846976⟩, ⟨(-336927433705 : ℚ) / 576460752303423488, (673854867421 : ℚ) / 1152921504606846976⟩, ⟨(-297263007501 : ℚ) / 576460752303423488, (594526015007 : ℚ) / 1152921504606846976⟩], ![⟨(-1959198490693 : ℚ) / 576460752303423488, (979599245619 : ℚ) / 288230376151711744⟩, ⟨(-4327007361781 : ℚ) / 1152921504606846976, (4327007361777 : ℚ) / 1152921504606846976⟩, ⟨(-3692018737413 : ℚ) / 1152921504606846976, (3692018737467 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state113, box113⟩

end ABCFlow.Leg7Tangent.Q3
