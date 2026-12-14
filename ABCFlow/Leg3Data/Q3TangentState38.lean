/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-13334601 : ℚ) / 576460752303423488, (26669239 : ℚ) / 1152921504606846976⟩, ⟨(-8585655 : ℚ) / 1152921504606846976, (8585663 : ℚ) / 1152921504606846976⟩, ⟨(-2004747 : ℚ) / 576460752303423488, (4009493 : ℚ) / 1152921504606846976⟩], ![⟨(-2278474065 : ℚ) / 576460752303423488, (2278474023 : ℚ) / 576460752303423488⟩, ⟨(-1077768175 : ℚ) / 1152921504606846976, (269442037 : ℚ) / 288230376151711744⟩, ⟨(-305139933 : ℚ) / 1152921504606846976, (76284983 : ℚ) / 288230376151711744⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state38, box38⟩

end ABCFlow.Leg3Tangent.Q3
