/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-306421892481 : ℚ) / 576460752303423488, (306421892037 : ℚ) / 576460752303423488⟩, ⟨(-59535092341 : ℚ) / 288230376151711744, (238140369373 : ℚ) / 1152921504606846976⟩, ⟨(-101339326509 : ℚ) / 1152921504606846976, (50669663253 : ℚ) / 576460752303423488⟩], ![⟨(-4477216203489 : ℚ) / 1152921504606846976, (2238608104159 : ℚ) / 576460752303423488⟩, ⟨(-1504924586215 : ℚ) / 1152921504606846976, (1504924586215 : ℚ) / 1152921504606846976⟩, ⟨(-150983639815 : ℚ) / 288230376151711744, (301967279631 : ℚ) / 576460752303423488⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state103, box103⟩

end ABCFlow.Leg8Tangent.Q0
