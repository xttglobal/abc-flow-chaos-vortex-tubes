/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-752794881 : ℚ) / 288230376151711744, (1505589743 : ℚ) / 576460752303423488⟩, ⟨(-59402445 : ℚ) / 288230376151711744, (14850611 : ℚ) / 72057594037927936⟩, ⟨(-227129553 : ℚ) / 1152921504606846976, (227129547 : ℚ) / 1152921504606846976⟩], ![⟨(-21998574749 : ℚ) / 288230376151711744, (87994298813 : ℚ) / 1152921504606846976⟩, ⟨(-2247167117 : ℚ) / 576460752303423488, (4494334241 : ℚ) / 1152921504606846976⟩, ⟨(-4336620117 : ℚ) / 1152921504606846976, (542077515 : ℚ) / 144115188075855872⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state65, box65⟩

end ABCFlow.Leg6Tangent.Q1
