/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-240289 : ℚ) / 1152921504606846976, (120145 : ℚ) / 576460752303423488⟩, ⟨(-365175 : ℚ) / 1152921504606846976, (91293 : ℚ) / 288230376151711744⟩, ⟨(-6935 : ℚ) / 72057594037927936, (110959 : ℚ) / 1152921504606846976⟩], ![⟨(-2378509 : ℚ) / 1152921504606846976, (2378503 : ℚ) / 1152921504606846976⟩, ⟨(-56113 : ℚ) / 18014398509481984, (448905 : ℚ) / 144115188075855872⟩, ⟨(-285377 : ℚ) / 288230376151711744, (1141507 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state13, box13⟩

end ABCFlow.Leg6Tangent.Q1
