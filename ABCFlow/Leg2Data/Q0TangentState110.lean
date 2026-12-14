/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-295174169295 : ℚ) / 1152921504606846976, (147587084469 : ℚ) / 576460752303423488⟩, ⟨(-301351212187 : ℚ) / 1152921504606846976, (18834450761 : ℚ) / 72057594037927936⟩, ⟨(-271548810335 : ℚ) / 1152921504606846976, (135774405171 : ℚ) / 576460752303423488⟩], ![⟨(-2371117547279 : ℚ) / 1152921504606846976, (592779386885 : ℚ) / 288230376151711744⟩, ⟨(-2142004608811 : ℚ) / 1152921504606846976, (2142004608777 : ℚ) / 1152921504606846976⟩, ⟨(-1845210051781 : ℚ) / 1152921504606846976, (461302512951 : ℚ) / 288230376151711744⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state110, box110⟩

end ABCFlow.Leg2Tangent.Q0
