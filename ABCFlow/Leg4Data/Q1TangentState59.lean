/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-3311860879 : ℚ) / 1152921504606846976, (3311863489 : ℚ) / 1152921504606846976⟩, ⟨(-1535774971 : ℚ) / 1152921504606846976, (1535774979 : ℚ) / 1152921504606846976⟩, ⟨(-664670317 : ℚ) / 576460752303423488, (664670317 : ℚ) / 576460752303423488⟩], ![⟨(-152026740087 : ℚ) / 1152921504606846976, (152026736749 : ℚ) / 1152921504606846976⟩, ⟨(-8315349791 : ℚ) / 576460752303423488, (16630699573 : ℚ) / 1152921504606846976⟩, ⟨(-6999907813 : ℚ) / 576460752303423488, (13999815627 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state59, box59⟩

end ABCFlow.Leg4Tangent.Q1
