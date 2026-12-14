/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-45068693 : ℚ) / 1152921504606846976, (2816795 : ℚ) / 72057594037927936⟩, ⟨(-18050693 : ℚ) / 576460752303423488, (36101405 : ℚ) / 1152921504606846976⟩, ⟨(-13441687 : ℚ) / 576460752303423488, (6720843 : ℚ) / 288230376151711744⟩], ![⟨(-138518887 : ℚ) / 144115188075855872, (1108151099 : ℚ) / 1152921504606846976⟩, ⟨(-983617159 : ℚ) / 1152921504606846976, (983617161 : ℚ) / 1152921504606846976⟩, ⟨(-194620495 : ℚ) / 288230376151711744, (778481983 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state33, box33⟩

end ABCFlow.Leg6Tangent.Q3
