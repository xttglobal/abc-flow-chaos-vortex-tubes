/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-13365 : ℚ) / 576460752303423488, (3341 : ℚ) / 144115188075855872⟩, ⟨(-5561 : ℚ) / 288230376151711744, (5561 : ℚ) / 288230376151711744⟩, ⟨(-10711 : ℚ) / 576460752303423488, (1339 : ℚ) / 72057594037927936⟩], ![⟨(-7386921 : ℚ) / 1152921504606846976, (7386921 : ℚ) / 1152921504606846976⟩, ⟨(-6175647 : ℚ) / 1152921504606846976, (3087823 : ℚ) / 576460752303423488⟩, ⟨(-2975623 : ℚ) / 576460752303423488, (1487811 : ℚ) / 288230376151711744⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state4, box4⟩

end ABCFlow.Leg4Tangent.Q1
