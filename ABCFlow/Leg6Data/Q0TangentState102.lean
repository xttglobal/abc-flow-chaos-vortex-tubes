/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-42125170225 : ℚ) / 1152921504606846976, (21062585239 : ℚ) / 576460752303423488⟩, ⟨(-16608061161 : ℚ) / 576460752303423488, (33216122673 : ℚ) / 1152921504606846976⟩, ⟨(-252667305 : ℚ) / 1152921504606846976, (31583413 : ℚ) / 144115188075855872⟩], ![⟨(-697641856459 : ℚ) / 1152921504606846976, (348820928187 : ℚ) / 576460752303423488⟩, ⟨(-265179232713 : ℚ) / 576460752303423488, (265179232711 : ℚ) / 576460752303423488⟩, ⟨(-3703801951 : ℚ) / 1152921504606846976, (3703801949 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state102, box102⟩

end ABCFlow.Leg6Tangent.Q0
