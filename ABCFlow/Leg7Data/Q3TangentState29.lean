/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-244141 : ℚ) / 72057594037927936, (3906253 : ℚ) / 1152921504606846976⟩, ⟨(-716723 : ℚ) / 288230376151711744, (2866887 : ℚ) / 1152921504606846976⟩, ⟨(-669285 : ℚ) / 1152921504606846976, (334643 : ℚ) / 576460752303423488⟩], ![⟨(-198484639 : ℚ) / 288230376151711744, (198484643 : ℚ) / 288230376151711744⟩, ⟨(-283083843 : ℚ) / 576460752303423488, (566167699 : ℚ) / 1152921504606846976⟩, ⟨(-107459537 : ℚ) / 1152921504606846976, (107459539 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state29, box29⟩

end ABCFlow.Leg7Tangent.Q3
