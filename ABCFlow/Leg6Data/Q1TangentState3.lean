/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-4195 : ℚ) / 288230376151711744, (16779 : ℚ) / 1152921504606846976⟩, ⟨(-16987 : ℚ) / 1152921504606846976, (8493 : ℚ) / 576460752303423488⟩, ⟨(-3411 : ℚ) / 288230376151711744, (3411 : ℚ) / 288230376151711744⟩], ![⟨(-18597 : ℚ) / 144115188075855872, (148775 : ℚ) / 1152921504606846976⟩, ⟨(-75495 : ℚ) / 576460752303423488, (75495 : ℚ) / 576460752303423488⟩, ⟨(-30497 : ℚ) / 288230376151711744, (121991 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state3, box3⟩

end ABCFlow.Leg6Tangent.Q1
