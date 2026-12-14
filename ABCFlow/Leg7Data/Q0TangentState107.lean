/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-36177419635 : ℚ) / 72057594037927936, (578838711405 : ℚ) / 1152921504606846976⟩, ⟨(-96148018505 : ℚ) / 288230376151711744, (192296037011 : ℚ) / 576460752303423488⟩, ⟨(-204925094947 : ℚ) / 1152921504606846976, (204925094939 : ℚ) / 1152921504606846976⟩], ![⟨(-2193577240213 : ℚ) / 576460752303423488, (4387154480595 : ℚ) / 1152921504606846976⟩, ⟨(-78950076001 : ℚ) / 36028797018963968, (2526402432007 : ℚ) / 1152921504606846976⟩, ⟨(-317796730839 : ℚ) / 288230376151711744, (1271186923371 : ℚ) / 1152921504606846976⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state107, box107⟩

end ABCFlow.Leg7Tangent.Q0
