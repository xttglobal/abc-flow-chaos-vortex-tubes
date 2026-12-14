/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-236995 : ℚ) / 1152921504606846976, (59249 : ℚ) / 288230376151711744⟩, ⟨(-84265 : ℚ) / 576460752303423488, (168529 : ℚ) / 1152921504606846976⟩, ⟨(-12433 : ℚ) / 144115188075855872, (99463 : ℚ) / 1152921504606846976⟩], ![⟨(-59818277 : ℚ) / 1152921504606846976, (59818273 : ℚ) / 1152921504606846976⟩, ⟨(-21335103 : ℚ) / 576460752303423488, (42670203 : ℚ) / 1152921504606846976⟩, ⟨(-25252133 : ℚ) / 1152921504606846976, (25252133 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state13, box13⟩

end ABCFlow.Leg2Tangent.Q1
