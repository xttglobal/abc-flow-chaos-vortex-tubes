/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-469804715727 : ℚ) / 1152921504606846976, (469804714315 : ℚ) / 1152921504606846976⟩, ⟨(-307972681513 : ℚ) / 1152921504606846976, (307972681527 : ℚ) / 1152921504606846976⟩, ⟨(-168482322753 : ℚ) / 1152921504606846976, (84241161375 : ℚ) / 576460752303423488⟩], ![⟨(-1694396149839 : ℚ) / 576460752303423488, (1694396149583 : ℚ) / 576460752303423488⟩, ⟨(-961131288089 : ℚ) / 576460752303423488, (1922262576193 : ℚ) / 1152921504606846976⟩, ⟨(-496924435353 : ℚ) / 576460752303423488, (248462217675 : ℚ) / 288230376151711744⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state106, box106⟩

end ABCFlow.Leg8Tangent.Q2
