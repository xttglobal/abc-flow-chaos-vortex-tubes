/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-776077313935 : ℚ) / 1152921504606846976, (194019328177 : ℚ) / 288230376151711744⟩, ⟨(-89633603797 : ℚ) / 1152921504606846976, (89633603801 : ℚ) / 1152921504606846976⟩, ⟨(-33228168085 : ℚ) / 576460752303423488, (33228168083 : ℚ) / 576460752303423488⟩], ![⟨(-1452137646411 : ℚ) / 288230376151711744, (5808550592311 : ℚ) / 1152921504606846976⟩, ⟨(-158011153869 : ℚ) / 288230376151711744, (316022307739 : ℚ) / 576460752303423488⟩, ⟨(-7220281049 : ℚ) / 18014398509481984, (462097987139 : ℚ) / 1152921504606846976⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state95, box95⟩

end ABCFlow.Leg8Tangent.Q0
