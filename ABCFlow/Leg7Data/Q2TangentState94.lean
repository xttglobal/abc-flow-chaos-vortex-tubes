/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-418200801223 : ℚ) / 576460752303423488, (209100401859 : ℚ) / 288230376151711744⟩, ⟨(-28728081209 : ℚ) / 288230376151711744, (114912324837 : ℚ) / 1152921504606846976⟩, ⟨(-35257504213 : ℚ) / 576460752303423488, (17628752107 : ℚ) / 288230376151711744⟩], ![⟨(-6622718441195 : ℚ) / 1152921504606846976, (6622718446497 : ℚ) / 1152921504606846976⟩, ⟨(-868939239047 : ℚ) / 1152921504606846976, (54308702439 : ℚ) / 72057594037927936⟩, ⟨(-528712288329 : ℚ) / 1152921504606846976, (528712288345 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state94, box94⟩

end ABCFlow.Leg7Tangent.Q2
