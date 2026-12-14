/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-37187273657 : ℚ) / 72057594037927936, (594996372803 : ℚ) / 1152921504606846976⟩, ⟨(-1720643835 : ℚ) / 18014398509481984, (110121205443 : ℚ) / 1152921504606846976⟩, ⟨(-31665631495 : ℚ) / 576460752303423488, (31665631491 : ℚ) / 576460752303423488⟩], ![⟨(-294682089085 : ℚ) / 72057594037927936, (2357456712989 : ℚ) / 576460752303423488⟩, ⟨(-104676104503 : ℚ) / 144115188075855872, (837408836017 : ℚ) / 1152921504606846976⟩, ⟨(-480100149251 : ℚ) / 1152921504606846976, (60012518657 : ℚ) / 144115188075855872⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state91, box91⟩

end ABCFlow.Leg7Tangent.Q1
