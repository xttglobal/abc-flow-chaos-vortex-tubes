/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-6727674493743 : ℚ) / 1152921504606846976, (6727674494419 : ℚ) / 1152921504606846976⟩, ⟨(-435440847117 : ℚ) / 576460752303423488, (435440847101 : ℚ) / 576460752303423488⟩, ⟨(-60078852989 : ℚ) / 288230376151711744, (60078852985 : ℚ) / 288230376151711744⟩], ![⟨(-40823052270721 : ℚ) / 1152921504606846976, (40823052271331 : ℚ) / 1152921504606846976⟩, ⟨(-5182748187077 : ℚ) / 1152921504606846976, (5182748187107 : ℚ) / 1152921504606846976⟩, ⟨(-1407536547435 : ℚ) / 1152921504606846976, (1407536547445 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state128, box128⟩

end ABCFlow.Leg8Tangent.Q3
