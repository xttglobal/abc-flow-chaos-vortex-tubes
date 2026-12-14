/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-52851 : ℚ) / 1152921504606846976, (26425 : ℚ) / 576460752303423488⟩, ⟨(-41547 : ℚ) / 1152921504606846976, (41547 : ℚ) / 1152921504606846976⟩, ⟨(-11175 : ℚ) / 288230376151711744, (11175 : ℚ) / 288230376151711744⟩], ![⟨(-11368293 : ℚ) / 1152921504606846976, (2842073 : ℚ) / 288230376151711744⟩, ⟨(-1123333 : ℚ) / 144115188075855872, (8986665 : ℚ) / 1152921504606846976⟩, ⟨(-4840423 : ℚ) / 576460752303423488, (9680847 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state6, box6⟩

end ABCFlow.Leg8Tangent.Q1
