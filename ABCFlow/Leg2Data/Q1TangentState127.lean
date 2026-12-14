/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-5001786933011 : ℚ) / 1152921504606846976, (5001786931685 : ℚ) / 1152921504606846976⟩, ⟨(-324686345113 : ℚ) / 576460752303423488, (10146448285 : ℚ) / 18014398509481984⟩, ⟨(-176571953325 : ℚ) / 1152921504606846976, (88285976667 : ℚ) / 576460752303423488⟩], ![⟨(-17571677367997 : ℚ) / 576460752303423488, (17571677367587 : ℚ) / 576460752303423488⟩, ⟨(-4471668157797 : ℚ) / 1152921504606846976, (4471668157791 : ℚ) / 1152921504606846976⟩, ⟨(-1196168226897 : ℚ) / 1152921504606846976, (74760514181 : ℚ) / 72057594037927936⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state127, box127⟩

end ABCFlow.Leg2Tangent.Q1
