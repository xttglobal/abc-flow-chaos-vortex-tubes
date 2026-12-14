/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-223469 : ℚ) / 576460752303423488, (223467 : ℚ) / 576460752303423488⟩, ⟨(-175063 : ℚ) / 576460752303423488, (350129 : ℚ) / 1152921504606846976⟩, ⟨(-5841 : ℚ) / 72057594037927936, (93457 : ℚ) / 1152921504606846976⟩], ![⟨(-120359055 : ℚ) / 1152921504606846976, (7522441 : ℚ) / 72057594037927936⟩, ⟨(-94330649 : ℚ) / 1152921504606846976, (94330641 : ℚ) / 1152921504606846976⟩, ⟨(-24724143 : ℚ) / 1152921504606846976, (6181035 : ℚ) / 288230376151711744⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state18, box18⟩

end ABCFlow.Leg3Tangent.Q3
