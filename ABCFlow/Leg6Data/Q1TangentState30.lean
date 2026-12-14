/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-15957771 : ℚ) / 576460752303423488, (31915517 : ℚ) / 1152921504606846976⟩, ⟨(-20587581 : ℚ) / 1152921504606846976, (20587571 : ℚ) / 1152921504606846976⟩, ⟨(-17605399 : ℚ) / 1152921504606846976, (17605399 : ℚ) / 1152921504606846976⟩], ![⟨(-660189081 : ℚ) / 1152921504606846976, (660189123 : ℚ) / 1152921504606846976⟩, ⟨(-243470401 : ℚ) / 576460752303423488, (486940833 : ℚ) / 1152921504606846976⟩, ⟨(-449091619 : ℚ) / 1152921504606846976, (224545809 : ℚ) / 576460752303423488⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state30, box30⟩

end ABCFlow.Leg6Tangent.Q1
