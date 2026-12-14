/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-27008864733 : ℚ) / 576460752303423488, (54017729249 : ℚ) / 1152921504606846976⟩, ⟨(-21157139857 : ℚ) / 576460752303423488, (10578569927 : ℚ) / 288230376151711744⟩, ⟨(-47282542675 : ℚ) / 1152921504606846976, (47282542671 : ℚ) / 1152921504606846976⟩], ![⟨(-107814482677 : ℚ) / 288230376151711744, (431257931927 : ℚ) / 1152921504606846976⟩, ⟨(-307221391287 : ℚ) / 1152921504606846976, (153610695649 : ℚ) / 576460752303423488⟩, ⟨(-341540055223 : ℚ) / 1152921504606846976, (42692506903 : ℚ) / 144115188075855872⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state76, box76⟩

end ABCFlow.Leg8Tangent.Q0
