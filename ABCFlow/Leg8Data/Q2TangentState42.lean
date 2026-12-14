/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-39971703 : ℚ) / 576460752303423488, (39971645 : ℚ) / 576460752303423488⟩, ⟨(-2408611 : ℚ) / 144115188075855872, (9634437 : ℚ) / 576460752303423488⟩, ⟨(-12129699 : ℚ) / 1152921504606846976, (12129697 : ℚ) / 1152921504606846976⟩], ![⟨(-4643355435 : ℚ) / 576460752303423488, (9286710833 : ℚ) / 1152921504606846976⟩, ⟨(-159353925 : ℚ) / 144115188075855872, (1274831383 : ℚ) / 1152921504606846976⟩, ⟨(-471310763 : ℚ) / 1152921504606846976, (471310765 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state42, box42⟩

end ABCFlow.Leg8Tangent.Q2
