/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-74471827 : ℚ) / 1152921504606846976, (18618015 : ℚ) / 288230376151711744⟩, ⟨(-4117163 : ℚ) / 288230376151711744, (16468677 : ℚ) / 1152921504606846976⟩, ⟨(-5540691 : ℚ) / 576460752303423488, (11081383 : ℚ) / 1152921504606846976⟩], ![⟨(-2712260739 : ℚ) / 288230376151711744, (5424521329 : ℚ) / 576460752303423488⟩, ⟨(-625374541 : ℚ) / 576460752303423488, (1250749059 : ℚ) / 1152921504606846976⟩, ⟨(-243552757 : ℚ) / 576460752303423488, (243552757 : ℚ) / 576460752303423488⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state43, box43⟩

end ABCFlow.Leg4Tangent.Q1
