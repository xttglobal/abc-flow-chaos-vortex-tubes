/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1499395 : ℚ) / 288230376151711744, (2998795 : ℚ) / 576460752303423488⟩, ⟨(-4516203 : ℚ) / 1152921504606846976, (4516219 : ℚ) / 1152921504606846976⟩, ⟨(-59119 : ℚ) / 36028797018963968, (59119 : ℚ) / 36028797018963968⟩], ![⟨(-40464087 : ℚ) / 576460752303423488, (80928179 : ℚ) / 1152921504606846976⟩, ⟨(-30576395 : ℚ) / 576460752303423488, (61152793 : ℚ) / 1152921504606846976⟩, ⟨(-29702991 : ℚ) / 1152921504606846976, (1856437 : ℚ) / 72057594037927936⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state23, box23⟩

end ABCFlow.Leg6Tangent.Q3
