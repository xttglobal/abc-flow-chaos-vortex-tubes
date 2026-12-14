/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-2686922282411 : ℚ) / 576460752303423488, (1343461141235 : ℚ) / 288230376151711744⟩, ⟨(-475403004001 : ℚ) / 576460752303423488, (950806008011 : ℚ) / 1152921504606846976⟩, ⟨(-288445951467 : ℚ) / 1152921504606846976, (144222975735 : ℚ) / 576460752303423488⟩], ![⟨(-4063763842947 : ℚ) / 144115188075855872, (16255055372293 : ℚ) / 576460752303423488⟩, ⟨(-5642777027369 : ℚ) / 1152921504606846976, (5642777027385 : ℚ) / 1152921504606846976⟩, ⟨(-842582861765 : ℚ) / 576460752303423488, (842582861771 : ℚ) / 576460752303423488⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state125, box125⟩

end ABCFlow.Leg8Tangent.Q1
