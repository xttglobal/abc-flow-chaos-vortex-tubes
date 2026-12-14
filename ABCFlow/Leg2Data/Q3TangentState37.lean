/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-2861083 : ℚ) / 144115188075855872, (22888661 : ℚ) / 1152921504606846976⟩, ⟨(-4040549 : ℚ) / 576460752303423488, (2020275 : ℚ) / 288230376151711744⟩, ⟨(-3484023 : ℚ) / 1152921504606846976, (3484023 : ℚ) / 1152921504606846976⟩], ![⟨(-1899574759 : ℚ) / 576460752303423488, (1899574733 : ℚ) / 576460752303423488⟩, ⟨(-517451387 : ℚ) / 576460752303423488, (517451381 : ℚ) / 576460752303423488⟩, ⟨(-17250183 : ℚ) / 72057594037927936, (17250183 : ℚ) / 72057594037927936⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state37, box37⟩

end ABCFlow.Leg2Tangent.Q3
