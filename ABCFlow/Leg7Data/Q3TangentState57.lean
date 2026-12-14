/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-2714623251 : ℚ) / 1152921504606846976, (2714622839 : ℚ) / 1152921504606846976⟩, ⟨(-134807171 : ℚ) / 144115188075855872, (1078457365 : ℚ) / 1152921504606846976⟩, ⟨(-875580101 : ℚ) / 1152921504606846976, (875580101 : ℚ) / 1152921504606846976⟩], ![⟨(-61837067889 : ℚ) / 576460752303423488, (123674137239 : ℚ) / 1152921504606846976⟩, ⟨(-11881286021 : ℚ) / 1152921504606846976, (2970321507 : ℚ) / 288230376151711744⟩, ⟨(-9050287735 : ℚ) / 1152921504606846976, (1131285967 : ℚ) / 144115188075855872⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state57, box57⟩

end ABCFlow.Leg7Tangent.Q3
