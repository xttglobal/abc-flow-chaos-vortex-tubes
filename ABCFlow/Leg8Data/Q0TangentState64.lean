/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-12002677223 : ℚ) / 1152921504606846976, (12002676573 : ℚ) / 1152921504606846976⟩, ⟨(-5036688007 : ℚ) / 576460752303423488, (10073376013 : ℚ) / 1152921504606846976⟩, ⟨(-9624792041 : ℚ) / 1152921504606846976, (4812396019 : ℚ) / 576460752303423488⟩], ![⟨(-213736846279 : ℚ) / 1152921504606846976, (213736849997 : ℚ) / 1152921504606846976⟩, ⟨(-77469254797 : ℚ) / 1152921504606846976, (19367313701 : ℚ) / 288230376151711744⟩, ⟨(-73566133523 : ℚ) / 1152921504606846976, (36783066761 : ℚ) / 576460752303423488⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state64, box64⟩

end ABCFlow.Leg8Tangent.Q0
