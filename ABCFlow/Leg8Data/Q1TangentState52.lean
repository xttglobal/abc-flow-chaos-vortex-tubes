/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-768566361 : ℚ) / 1152921504606846976, (768566429 : ℚ) / 1152921504606846976⟩, ⟨(-102514543 : ℚ) / 576460752303423488, (102514541 : ℚ) / 576460752303423488⟩, ⟨(-179024555 : ℚ) / 1152921504606846976, (179024555 : ℚ) / 1152921504606846976⟩], ![⟨(-25386887597 : ℚ) / 576460752303423488, (50773775649 : ℚ) / 1152921504606846976⟩, ⟨(-3150321325 : ℚ) / 1152921504606846976, (1575160665 : ℚ) / 576460752303423488⟩, ⟨(-2209311451 : ℚ) / 1152921504606846976, (552327863 : ℚ) / 288230376151711744⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state52, box52⟩

end ABCFlow.Leg8Tangent.Q1
