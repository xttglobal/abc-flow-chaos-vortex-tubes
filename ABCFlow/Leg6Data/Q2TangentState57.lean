/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1277645071 : ℚ) / 1152921504606846976, (638822509 : ℚ) / 576460752303423488⟩, ⟨(-71020589 : ℚ) / 1152921504606846976, (71020585 : ℚ) / 1152921504606846976⟩, ⟨(-9126335 : ℚ) / 144115188075855872, (4563167 : ℚ) / 72057594037927936⟩], ![⟨(-9649883025 : ℚ) / 288230376151711744, (38599532091 : ℚ) / 1152921504606846976⟩, ⟨(-1031588723 : ℚ) / 576460752303423488, (2063177443 : ℚ) / 1152921504606846976⟩, ⟨(-2164246925 : ℚ) / 1152921504606846976, (2164246921 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state57, box57⟩

end ABCFlow.Leg6Tangent.Q2
