/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-96171 : ℚ) / 576460752303423488, (192341 : ℚ) / 1152921504606846976⟩, ⟨(-70751 : ℚ) / 288230376151711744, (141501 : ℚ) / 576460752303423488⟩, ⟨(-90707 : ℚ) / 1152921504606846976, (90707 : ℚ) / 1152921504606846976⟩], ![⟨(-937057 : ℚ) / 576460752303423488, (1874119 : ℚ) / 1152921504606846976⟩, ⟨(-1372727 : ℚ) / 576460752303423488, (2745453 : ℚ) / 1152921504606846976⟩, ⟨(-113777 : ℚ) / 144115188075855872, (113777 : ℚ) / 144115188075855872⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state12, box12⟩

end ABCFlow.Leg6Tangent.Q2
