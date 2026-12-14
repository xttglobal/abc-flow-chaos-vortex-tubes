/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-580702197803 : ℚ) / 1152921504606846976, (145175550109 : ℚ) / 288230376151711744⟩, ⟨(-20056075957 : ℚ) / 288230376151711744, (80224303827 : ℚ) / 1152921504606846976⟩, ⟨(-27187228295 : ℚ) / 576460752303423488, (54374456595 : ℚ) / 1152921504606846976⟩], ![⟨(-5361433524965 : ℚ) / 1152921504606846976, (5361433527685 : ℚ) / 1152921504606846976⟩, ⟨(-660425888609 : ℚ) / 1152921504606846976, (660425888609 : ℚ) / 1152921504606846976⟩, ⟨(-214823158547 : ℚ) / 576460752303423488, (214823158547 : ℚ) / 576460752303423488⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state99, box99⟩

end ABCFlow.Leg3Tangent.Q1
