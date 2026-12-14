/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-380793 : ℚ) / 1152921504606846976, (190397 : ℚ) / 576460752303423488⟩, ⟨(-266437 : ℚ) / 1152921504606846976, (266437 : ℚ) / 1152921504606846976⟩, ⟨(-113899 : ℚ) / 1152921504606846976, (56951 : ℚ) / 576460752303423488⟩], ![⟨(-20995133 : ℚ) / 288230376151711744, (83980529 : ℚ) / 1152921504606846976⟩, ⟨(-29441167 : ℚ) / 576460752303423488, (29441167 : ℚ) / 576460752303423488⟩, ⟨(-25185731 : ℚ) / 1152921504606846976, (6296433 : ℚ) / 288230376151711744⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state15, box15⟩

end ABCFlow.Leg8Tangent.Q1
