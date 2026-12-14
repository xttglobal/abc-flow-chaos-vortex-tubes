/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State154
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box154 : Fin 2 → JetChecker.Box := ![![⟨(-3573407638639 : ℚ) / 1152921504606846976, (3573407647543 : ℚ) / 1152921504606846976⟩, ⟨(-306179230935 : ℚ) / 1152921504606846976, (306179231003 : ℚ) / 1152921504606846976⟩, ⟨(-41788050849 : ℚ) / 288230376151711744, (167152203403 : ℚ) / 1152921504606846976⟩], ![⟨(-36763993616311 : ℚ) / 1152921504606846976, (18381996807371 : ℚ) / 576460752303423488⟩, ⟨(-957738396703 : ℚ) / 576460752303423488, (957738396701 : ℚ) / 576460752303423488⟩, ⟨(-987696400897 : ℚ) / 1152921504606846976, (987696400893 : ℚ) / 1152921504606846976⟩]]

def state154 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state154, box154⟩

end ABCFlow.Leg6Tangent.Q0
