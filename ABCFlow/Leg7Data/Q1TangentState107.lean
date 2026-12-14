/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-291431729143 : ℚ) / 576460752303423488, (36428965857 : ℚ) / 72057594037927936⟩, ⟨(-386970912459 : ℚ) / 1152921504606846976, (386970912469 : ℚ) / 1152921504606846976⟩, ⟨(-102935334391 : ℚ) / 576460752303423488, (102935334387 : ℚ) / 576460752303423488⟩], ![⟨(-276480178945 : ℚ) / 72057594037927936, (4423682863613 : ℚ) / 1152921504606846976⟩, ⟨(-636635385857 : ℚ) / 288230376151711744, (2546541543421 : ℚ) / 1152921504606846976⟩, ⟨(-639772833445 : ℚ) / 576460752303423488, (1279545666895 : ℚ) / 1152921504606846976⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state107, box107⟩

end ABCFlow.Leg7Tangent.Q1
