/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-3803488871 : ℚ) / 1152921504606846976, (3803487761 : ℚ) / 1152921504606846976⟩, ⟨(-231955805 : ℚ) / 144115188075855872, (1855646437 : ℚ) / 1152921504606846976⟩, ⟨(-437207419 : ℚ) / 288230376151711744, (874414839 : ℚ) / 576460752303423488⟩], ![⟨(-146064351709 : ℚ) / 1152921504606846976, (73032175459 : ℚ) / 576460752303423488⟩, ⟨(-19588979321 : ℚ) / 1152921504606846976, (9794489659 : ℚ) / 576460752303423488⟩, ⟨(-18032298637 : ℚ) / 1152921504606846976, (18032298637 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state59, box59⟩

end ABCFlow.Leg2Tangent.Q1
