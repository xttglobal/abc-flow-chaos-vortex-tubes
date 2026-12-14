/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-271391 : ℚ) / 576460752303423488, (542781 : ℚ) / 1152921504606846976⟩, ⟨(-96967 : ℚ) / 144115188075855872, (193933 : ℚ) / 288230376151711744⟩, ⟨(-106623 : ℚ) / 576460752303423488, (106623 : ℚ) / 576460752303423488⟩], ![⟨(-5706649 : ℚ) / 1152921504606846976, (2853321 : ℚ) / 576460752303423488⟩, ⟨(-8060233 : ℚ) / 1152921504606846976, (8060247 : ℚ) / 1152921504606846976⟩, ⟨(-2405279 : ℚ) / 1152921504606846976, (2405279 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state16, box16⟩

end ABCFlow.Leg6Tangent.Q1
