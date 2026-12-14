/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-9085047 : ℚ) / 576460752303423488, (18170091 : ℚ) / 1152921504606846976⟩, ⟨(-7060287 : ℚ) / 1152921504606846976, (7060289 : ℚ) / 1152921504606846976⟩, ⟨(-2802845 : ℚ) / 1152921504606846976, (700711 : ℚ) / 288230376151711744⟩], ![⟨(-1573251137 : ℚ) / 576460752303423488, (1573251115 : ℚ) / 576460752303423488⟩, ⟨(-492604429 : ℚ) / 576460752303423488, (492604423 : ℚ) / 576460752303423488⟩, ⟨(-61845345 : ℚ) / 288230376151711744, (247381379 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state36, box36⟩

end ABCFlow.Leg2Tangent.Q3
