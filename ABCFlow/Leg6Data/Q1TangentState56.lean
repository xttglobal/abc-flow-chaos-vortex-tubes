/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-275904137 : ℚ) / 288230376151711744, (137952067 : ℚ) / 144115188075855872⟩, ⟨(-2212409 : ℚ) / 36028797018963968, (70797083 : ℚ) / 1152921504606846976⟩, ⟨(-40383659 : ℚ) / 576460752303423488, (40383657 : ℚ) / 576460752303423488⟩], ![⟨(-16693568069 : ℚ) / 576460752303423488, (33387136061 : ℚ) / 1152921504606846976⟩, ⟨(-2093864715 : ℚ) / 1152921504606846976, (1046932363 : ℚ) / 576460752303423488⟩, ⟨(-1218195713 : ℚ) / 576460752303423488, (2436391431 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state56, box56⟩

end ABCFlow.Leg6Tangent.Q1
