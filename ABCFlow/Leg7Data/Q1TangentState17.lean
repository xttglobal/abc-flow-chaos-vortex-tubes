/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-116357 : ℚ) / 288230376151711744, (232711 : ℚ) / 576460752303423488⟩, ⟨(-344681 : ℚ) / 1152921504606846976, (172335 : ℚ) / 576460752303423488⟩, ⟨(-106305 : ℚ) / 1152921504606846976, (53151 : ℚ) / 576460752303423488⟩], ![⟨(-52935383 : ℚ) / 576460752303423488, (6616923 : ℚ) / 72057594037927936⟩, ⟨(-4903845 : ℚ) / 72057594037927936, (39230759 : ℚ) / 576460752303423488⟩, ⟨(-3002505 : ℚ) / 144115188075855872, (12010019 : ℚ) / 576460752303423488⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state17, box17⟩

end ABCFlow.Leg7Tangent.Q1
