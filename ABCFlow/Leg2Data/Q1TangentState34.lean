/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-2819675 : ℚ) / 288230376151711744, (2819669 : ℚ) / 288230376151711744⟩, ⟨(-5360587 : ℚ) / 1152921504606846976, (5360573 : ℚ) / 1152921504606846976⟩, ⟨(-451087 : ℚ) / 288230376151711744, (451087 : ℚ) / 288230376151711744⟩], ![⟨(-1059097143 : ℚ) / 576460752303423488, (2118194267 : ℚ) / 1152921504606846976⟩, ⟨(-13604203 : ℚ) / 18014398509481984, (217667247 : ℚ) / 288230376151711744⟩, ⟨(-195109697 : ℚ) / 1152921504606846976, (195109697 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state34, box34⟩

end ABCFlow.Leg2Tangent.Q1
