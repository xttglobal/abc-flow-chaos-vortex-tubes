/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-379475552135 : ℚ) / 576460752303423488, (379475551693 : ℚ) / 576460752303423488⟩, ⟨(-28876357205 : ℚ) / 288230376151711744, (115505428827 : ℚ) / 1152921504606846976⟩, ⟨(-33322193215 : ℚ) / 576460752303423488, (16661096607 : ℚ) / 288230376151711744⟩], ![⟨(-6021048246275 : ℚ) / 1152921504606846976, (6021048249453 : ℚ) / 1152921504606846976⟩, ⟨(-438796163479 : ℚ) / 576460752303423488, (877592326941 : ℚ) / 1152921504606846976⟩, ⟨(-251609326661 : ℚ) / 576460752303423488, (503218653335 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state93, box93⟩

end ABCFlow.Leg7Tangent.Q3
