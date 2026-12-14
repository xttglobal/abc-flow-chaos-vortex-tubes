/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-675032624075 : ℚ) / 1152921504606846976, (675032624347 : ℚ) / 1152921504606846976⟩, ⟨(-103692283295 : ℚ) / 576460752303423488, (207384566587 : ℚ) / 1152921504606846976⟩, ⟨(-43391387191 : ℚ) / 576460752303423488, (86782774385 : ℚ) / 1152921504606846976⟩], ![⟨(-309812823409 : ℚ) / 72057594037927936, (2478502588179 : ℚ) / 576460752303423488⟩, ⟨(-331053553427 : ℚ) / 288230376151711744, (165526776711 : ℚ) / 144115188075855872⟩, ⟨(-261576541119 : ℚ) / 576460752303423488, (130788270561 : ℚ) / 288230376151711744⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state102, box102⟩

end ABCFlow.Leg8Tangent.Q1
