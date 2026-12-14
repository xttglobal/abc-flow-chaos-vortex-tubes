/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-30028319 : ℚ) / 576460752303423488, (15014209 : ℚ) / 288230376151711744⟩, ⟨(-7050041 : ℚ) / 576460752303423488, (14100107 : ℚ) / 1152921504606846976⟩, ⟨(-8874385 : ℚ) / 1152921504606846976, (4437193 : ℚ) / 576460752303423488⟩], ![⟨(-2287116371 : ℚ) / 288230376151711744, (9148465229 : ℚ) / 1152921504606846976⟩, ⟨(-607783389 : ℚ) / 576460752303423488, (607783377 : ℚ) / 576460752303423488⟩, ⟨(-55314095 : ℚ) / 144115188075855872, (55314095 : ℚ) / 144115188075855872⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state42, box42⟩

end ABCFlow.Leg4Tangent.Q1
