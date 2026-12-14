/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-1053484264821 : ℚ) / 576460752303423488, (2106968530349 : ℚ) / 1152921504606846976⟩, ⟨(-199698777761 : ℚ) / 288230376151711744, (24962347221 : ℚ) / 36028797018963968⟩, ⟨(-273210225521 : ℚ) / 1152921504606846976, (136605112767 : ℚ) / 576460752303423488⟩], ![⟨(-15837966985753 : ℚ) / 1152921504606846976, (7918983493279 : ℚ) / 576460752303423488⟩, ⟨(-5880509469913 : ℚ) / 1152921504606846976, (5880509469917 : ℚ) / 1152921504606846976⟩, ⟨(-989460244621 : ℚ) / 576460752303423488, (1978920489247 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state121, box121⟩

end ABCFlow.Leg3Tangent.Q1
