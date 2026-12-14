/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-1953035 : ℚ) / 576460752303423488, (976523 : ℚ) / 288230376151711744⟩, ⟨(-22391 : ℚ) / 9007199254740992, (2866073 : ℚ) / 1152921504606846976⟩, ⟨(-83633 : ℚ) / 144115188075855872, (83633 : ℚ) / 144115188075855872⟩], ![⟨(-793830519 : ℚ) / 1152921504606846976, (396915271 : ℚ) / 576460752303423488⟩, ⟨(-282955411 : ℚ) / 576460752303423488, (141477711 : ℚ) / 288230376151711744⟩, ⟨(-6711019 : ℚ) / 72057594037927936, (107376303 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state29, box29⟩

end ABCFlow.Leg7Tangent.Q2
