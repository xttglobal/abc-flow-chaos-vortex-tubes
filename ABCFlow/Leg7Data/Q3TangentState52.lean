/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-751781361 : ℚ) / 1152921504606846976, (187945291 : ℚ) / 288230376151711744⟩, ⟨(-187804685 : ℚ) / 1152921504606846976, (187804679 : ℚ) / 1152921504606846976⟩, ⟨(-82444267 : ℚ) / 576460752303423488, (164888535 : ℚ) / 1152921504606846976⟩], ![⟨(-53542320923 : ℚ) / 1152921504606846976, (53542321621 : ℚ) / 1152921504606846976⟩, ⟨(-853704249 : ℚ) / 288230376151711744, (853704251 : ℚ) / 288230376151711744⟩, ⟨(-1159337539 : ℚ) / 576460752303423488, (579668769 : ℚ) / 288230376151711744⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state52, box52⟩

end ABCFlow.Leg7Tangent.Q3
