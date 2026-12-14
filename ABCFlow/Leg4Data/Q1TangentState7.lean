/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-5839 : ℚ) / 144115188075855872, (23355 : ℚ) / 576460752303423488⟩, ⟨(-43825 : ℚ) / 1152921504606846976, (43825 : ℚ) / 1152921504606846976⟩, ⟨(-4813 : ℚ) / 144115188075855872, (19253 : ℚ) / 576460752303423488⟩], ![⟨(-825239 : ℚ) / 72057594037927936, (13203825 : ℚ) / 1152921504606846976⟩, ⟨(-6229121 : ℚ) / 576460752303423488, (12458239 : ℚ) / 1152921504606846976⟩, ⟨(-10963075 : ℚ) / 1152921504606846976, (5481537 : ℚ) / 576460752303423488⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state7, box7⟩

end ABCFlow.Leg4Tangent.Q1
