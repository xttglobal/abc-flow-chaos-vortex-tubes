/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-3253308281 : ℚ) / 288230376151711744, (13013232395 : ℚ) / 1152921504606846976⟩, ⟨(-9477323337 : ℚ) / 576460752303423488, (4738661667 : ℚ) / 288230376151711744⟩, ⟨(-8083013081 : ℚ) / 576460752303423488, (8083013083 : ℚ) / 576460752303423488⟩], ![⟨(-91310536855 : ℚ) / 576460752303423488, (91310536595 : ℚ) / 576460752303423488⟩, ⟨(-20157319145 : ℚ) / 144115188075855872, (40314638289 : ℚ) / 288230376151711744⟩, ⟨(-68316110691 : ℚ) / 576460752303423488, (17079027673 : ℚ) / 144115188075855872⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state69, box69⟩

end ABCFlow.Leg2Tangent.Q1
