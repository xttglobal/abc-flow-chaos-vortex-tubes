/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State161
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box161 : Fin 2 → JetChecker.Box := ![![⟨(-3864512320289 : ℚ) / 1152921504606846976, (1932256164759 : ℚ) / 576460752303423488⟩, ⟨(-237977560251 : ℚ) / 576460752303423488, (118988780141 : ℚ) / 288230376151711744⟩, ⟨(-141317719825 : ℚ) / 576460752303423488, (141317719827 : ℚ) / 576460752303423488⟩], ![⟨(-19428280332295 : ℚ) / 576460752303423488, (19428280331483 : ℚ) / 576460752303423488⟩, ⟨(-1340433281711 : ℚ) / 576460752303423488, (2680866563419 : ℚ) / 1152921504606846976⟩, ⟨(-365164718191 : ℚ) / 288230376151711744, (730329436381 : ℚ) / 576460752303423488⟩]]

def state161 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state161, box161⟩

end ABCFlow.Leg6Tangent.Q0
