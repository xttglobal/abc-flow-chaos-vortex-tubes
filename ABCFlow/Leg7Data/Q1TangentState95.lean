/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-227125530199 : ℚ) / 288230376151711744, (908502112359 : ℚ) / 1152921504606846976⟩, ⟨(-112679106863 : ℚ) / 1152921504606846976, (28169776717 : ℚ) / 288230376151711744⟩, ⟨(-9483634685 : ℚ) / 144115188075855872, (37934538737 : ℚ) / 576460752303423488⟩], ![⟨(-7178231368289 : ℚ) / 1152921504606846976, (7178231369203 : ℚ) / 1152921504606846976⟩, ⟨(-846230426925 : ℚ) / 1152921504606846976, (846230426919 : ℚ) / 1152921504606846976⟩, ⟨(-281709169801 : ℚ) / 576460752303423488, (563418339605 : ℚ) / 1152921504606846976⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state95, box95⟩

end ABCFlow.Leg7Tangent.Q1
