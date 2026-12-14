/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-157708830021 : ℚ) / 288230376151711744, (315417662477 : ℚ) / 576460752303423488⟩, ⟨(-25814103625 : ℚ) / 1152921504606846976, (6453525951 : ℚ) / 288230376151711744⟩, ⟨(-7480495969 : ℚ) / 1152921504606846976, (7480495969 : ℚ) / 1152921504606846976⟩], ![⟨(-10148799119693 : ℚ) / 1152921504606846976, (10148799118949 : ℚ) / 1152921504606846976⟩, ⟨(-333444325671 : ℚ) / 1152921504606846976, (166722162835 : ℚ) / 576460752303423488⟩, ⟨(-50659258097 : ℚ) / 1152921504606846976, (50659258099 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state119, box119⟩

end ABCFlow.Leg6Tangent.Q0
