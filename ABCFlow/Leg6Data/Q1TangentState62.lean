/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-1221520515 : ℚ) / 576460752303423488, (2443040999 : ℚ) / 1152921504606846976⟩, ⟨(-7489061 : ℚ) / 72057594037927936, (119824973 : ℚ) / 1152921504606846976⟩, ⟨(-109898617 : ℚ) / 1152921504606846976, (27474653 : ℚ) / 288230376151711744⟩], ![⟨(-72803089047 : ℚ) / 1152921504606846976, (72803088891 : ℚ) / 1152921504606846976⟩, ⟨(-2760696557 : ℚ) / 1152921504606846976, (2760696565 : ℚ) / 1152921504606846976⟩, ⟨(-1265146863 : ℚ) / 576460752303423488, (2530293729 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state62, box62⟩

end ABCFlow.Leg6Tangent.Q1
