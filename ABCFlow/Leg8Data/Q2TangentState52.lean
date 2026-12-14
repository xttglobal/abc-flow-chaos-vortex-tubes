/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-768891613 : ℚ) / 1152921504606846976, (384445527 : ℚ) / 576460752303423488⟩, ⟨(-25631663 : ℚ) / 144115188075855872, (102526647 : ℚ) / 576460752303423488⟩, ⟨(-179070565 : ℚ) / 1152921504606846976, (179070565 : ℚ) / 1152921504606846976⟩], ![⟨(-50801689995 : ℚ) / 1152921504606846976, (6350211227 : ℚ) / 144115188075855872⟩, ⟨(-1577080577 : ℚ) / 576460752303423488, (3154161143 : ℚ) / 1152921504606846976⟩, ⟨(-1105984769 : ℚ) / 576460752303423488, (2211969541 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state52, box52⟩

end ABCFlow.Leg8Tangent.Q2
