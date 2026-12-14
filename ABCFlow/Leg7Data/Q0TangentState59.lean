/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-4548871427 : ℚ) / 1152921504606846976, (2274434465 : ℚ) / 576460752303423488⟩, ⟨(-1072709059 : ℚ) / 576460752303423488, (2145418099 : ℚ) / 1152921504606846976⟩, ⟨(-463947373 : ℚ) / 288230376151711744, (463947373 : ℚ) / 288230376151711744⟩], ![⟨(-41602422621 : ℚ) / 288230376151711744, (166409690585 : ℚ) / 1152921504606846976⟩, ⟨(-21366339091 : ℚ) / 1152921504606846976, (2670792387 : ℚ) / 144115188075855872⟩, ⟨(-17939785083 : ℚ) / 1152921504606846976, (8969892543 : ℚ) / 576460752303423488⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state59, box59⟩

end ABCFlow.Leg7Tangent.Q0
