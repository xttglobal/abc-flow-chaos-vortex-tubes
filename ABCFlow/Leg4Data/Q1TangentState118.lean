/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1103248623677 : ℚ) / 1152921504606846976, (1103248625045 : ℚ) / 1152921504606846976⟩, ⟨(-400208454245 : ℚ) / 576460752303423488, (800416908507 : ℚ) / 1152921504606846976⟩, ⟨(-363366782885 : ℚ) / 1152921504606846976, (181683391447 : ℚ) / 576460752303423488⟩], ![⟨(-7676875964425 : ℚ) / 1152921504606846976, (7676875962681 : ℚ) / 1152921504606846976⟩, ⟨(-668897502751 : ℚ) / 144115188075855872, (2675590011003 : ℚ) / 576460752303423488⟩, ⟨(-595821301281 : ℚ) / 288230376151711744, (297910650641 : ℚ) / 144115188075855872⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state118, box118⟩

end ABCFlow.Leg4Tangent.Q1
