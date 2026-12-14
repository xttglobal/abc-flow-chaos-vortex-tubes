/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-3551536495 : ℚ) / 288230376151711744, (7103073067 : ℚ) / 576460752303423488⟩, ⟨(-7522029307 : ℚ) / 576460752303423488, (15044058615 : ℚ) / 1152921504606846976⟩, ⟨(-3156591055 : ℚ) / 288230376151711744, (12626364221 : ℚ) / 1152921504606846976⟩], ![⟨(-211151907961 : ℚ) / 1152921504606846976, (211151909009 : ℚ) / 1152921504606846976⟩, ⟨(-112335856755 : ℚ) / 1152921504606846976, (56167928379 : ℚ) / 576460752303423488⟩, ⟨(-46898324857 : ℚ) / 576460752303423488, (93796649717 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state66, box66⟩

end ABCFlow.Leg8Tangent.Q1
