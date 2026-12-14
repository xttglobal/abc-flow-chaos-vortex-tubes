/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-148378657419 : ℚ) / 576460752303423488, (74189328537 : ℚ) / 288230376151711744⟩, ⟨(-151300944897 : ℚ) / 576460752303423488, (37825236223 : ℚ) / 144115188075855872⟩, ⟨(-272802754349 : ℚ) / 1152921504606846976, (272802754365 : ℚ) / 1152921504606846976⟩], ![⟨(-1193520119479 : ℚ) / 576460752303423488, (1193520119239 : ℚ) / 576460752303423488⟩, ⟨(-1077219462607 : ℚ) / 576460752303423488, (134652432825 : ℚ) / 72057594037927936⟩, ⟨(-1856855676123 : ℚ) / 1152921504606846976, (928427838063 : ℚ) / 576460752303423488⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state110, box110⟩

end ABCFlow.Leg2Tangent.Q1
