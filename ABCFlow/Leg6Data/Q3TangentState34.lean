/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-25519845 : ℚ) / 576460752303423488, (25519857 : ℚ) / 576460752303423488⟩, ⟨(-10607005 : ℚ) / 288230376151711744, (5303505 : ℚ) / 144115188075855872⟩, ⟨(-3705879 : ℚ) / 144115188075855872, (29647029 : ℚ) / 1152921504606846976⟩], ![⟨(-163263111 : ℚ) / 144115188075855872, (653052445 : ℚ) / 576460752303423488⟩, ⟨(-1184974195 : ℚ) / 1152921504606846976, (1184974197 : ℚ) / 1152921504606846976⟩, ⟨(-439747213 : ℚ) / 576460752303423488, (219873607 : ℚ) / 288230376151711744⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state34, box34⟩

end ABCFlow.Leg6Tangent.Q3
