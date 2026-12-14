/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-75701 : ℚ) / 576460752303423488, (151399 : ℚ) / 1152921504606846976⟩, ⟨(-119691 : ℚ) / 1152921504606846976, (29923 : ℚ) / 288230376151711744⟩, ⟨(-86295 : ℚ) / 1152921504606846976, (86297 : ℚ) / 1152921504606846976⟩], ![⟨(-9527201 : ℚ) / 288230376151711744, (38108805 : ℚ) / 1152921504606846976⟩, ⟨(-30248751 : ℚ) / 1152921504606846976, (15124375 : ℚ) / 576460752303423488⟩, ⟨(-21876525 : ℚ) / 1152921504606846976, (1367283 : ℚ) / 72057594037927936⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state11, box11⟩

end ABCFlow.Leg2Tangent.Q2
