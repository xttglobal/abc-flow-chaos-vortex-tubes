/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-3646853 : ℚ) / 576460752303423488, (7293647 : ℚ) / 1152921504606846976⟩, ⟨(-2390763 : ℚ) / 576460752303423488, (2390743 : ℚ) / 576460752303423488⟩, ⟨(-334627 : ℚ) / 288230376151711744, (334627 : ℚ) / 288230376151711744⟩], ![⟨(-1360793655 : ℚ) / 1152921504606846976, (680396831 : ℚ) / 576460752303423488⟩, ⟨(-51678139 : ℚ) / 72057594037927936, (413425113 : ℚ) / 576460752303423488⟩, ⟨(-42772697 : ℚ) / 288230376151711744, (42772697 : ℚ) / 288230376151711744⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state32, box32⟩

end ABCFlow.Leg7Tangent.Q1
