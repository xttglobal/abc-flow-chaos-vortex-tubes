/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-30699 : ℚ) / 1152921504606846976, (15349 : ℚ) / 576460752303423488⟩, ⟨(-6385 : ℚ) / 288230376151711744, (6385 : ℚ) / 288230376151711744⟩, ⟨(-24593 : ℚ) / 1152921504606846976, (1537 : ℚ) / 72057594037927936⟩], ![⟨(-3715341 : ℚ) / 576460752303423488, (928835 : ℚ) / 144115188075855872⟩, ⟨(-3105331 : ℚ) / 576460752303423488, (6210661 : ℚ) / 1152921504606846976⟩, ⟨(-5984551 : ℚ) / 1152921504606846976, (748069 : ℚ) / 144115188075855872⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state4, box4⟩

end ABCFlow.Leg2Tangent.Q1
