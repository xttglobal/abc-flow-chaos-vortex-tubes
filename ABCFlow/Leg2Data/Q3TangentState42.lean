/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-17296237 : ℚ) / 288230376151711744, (34592473 : ℚ) / 576460752303423488⟩, ⟨(-8229755 : ℚ) / 576460752303423488, (2057439 : ℚ) / 144115188075855872⟩, ⟨(-5192035 : ℚ) / 576460752303423488, (5192035 : ℚ) / 576460752303423488⟩], ![⟨(-4605812557 : ℚ) / 576460752303423488, (4605812499 : ℚ) / 576460752303423488⟩, ⟨(-619894335 : ℚ) / 576460752303423488, (309947165 : ℚ) / 288230376151711744⟩, ⟨(-114139109 : ℚ) / 288230376151711744, (456556437 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state42, box42⟩

end ABCFlow.Leg2Tangent.Q3
