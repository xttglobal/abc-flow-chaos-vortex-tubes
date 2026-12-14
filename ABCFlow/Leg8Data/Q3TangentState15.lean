/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-190399 : ℚ) / 576460752303423488, (380793 : ℚ) / 1152921504606846976⟩, ⟨(-266385 : ℚ) / 1152921504606846976, (66597 : ℚ) / 288230376151711744⟩, ⟨(-14235 : ℚ) / 144115188075855872, (113881 : ℚ) / 1152921504606846976⟩], ![⟨(-5248571 : ℚ) / 72057594037927936, (41988567 : ℚ) / 576460752303423488⟩, ⟨(-14716811 : ℚ) / 288230376151711744, (58867245 : ℚ) / 1152921504606846976⟩, ⟨(-1573759 : ℚ) / 72057594037927936, (25180141 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state15, box15⟩

end ABCFlow.Leg8Tangent.Q3
