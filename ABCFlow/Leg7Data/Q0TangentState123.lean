/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-4404582426471 : ℚ) / 1152921504606846976, (2202291212403 : ℚ) / 576460752303423488⟩, ⟨(-676557059351 : ℚ) / 576460752303423488, (1353114118659 : ℚ) / 1152921504606846976⟩, ⟨(-501656334303 : ℚ) / 1152921504606846976, (501656334281 : ℚ) / 1152921504606846976⟩], ![⟨(-14042322853147 : ℚ) / 576460752303423488, (14042322853137 : ℚ) / 576460752303423488⟩, ⟨(-4232655635731 : ℚ) / 576460752303423488, (2116327817877 : ℚ) / 288230376151711744⟩, ⟨(-3090670202809 : ℚ) / 1152921504606846976, (3090670202843 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state123, box123⟩

end ABCFlow.Leg7Tangent.Q0
