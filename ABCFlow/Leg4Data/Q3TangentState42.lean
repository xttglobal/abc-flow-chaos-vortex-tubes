/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-30048729 : ℚ) / 576460752303423488, (60097249 : ℚ) / 1152921504606846976⟩, ⟨(-7065085 : ℚ) / 576460752303423488, (14130139 : ℚ) / 1152921504606846976⟩, ⟨(-8885077 : ℚ) / 1152921504606846976, (8885077 : ℚ) / 1152921504606846976⟩], ![⟨(-4577798613 : ℚ) / 576460752303423488, (9155597363 : ℚ) / 1152921504606846976⟩, ⟨(-609906567 : ℚ) / 576460752303423488, (1219813141 : ℚ) / 1152921504606846976⟩, ⟨(-55483017 : ℚ) / 144115188075855872, (55483017 : ℚ) / 144115188075855872⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state42, box42⟩

end ABCFlow.Leg4Tangent.Q3
