/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-791077862465 : ℚ) / 1152921504606846976, (791077860315 : ℚ) / 1152921504606846976⟩, ⟨(-916292578453 : ℚ) / 1152921504606846976, (458146289221 : ℚ) / 576460752303423488⟩, ⟨(-646434623881 : ℚ) / 1152921504606846976, (646434623859 : ℚ) / 1152921504606846976⟩], ![⟨(-1334441758389 : ℚ) / 288230376151711744, (5337767033781 : ℚ) / 1152921504606846976⟩, ⟨(-5800170233223 : ℚ) / 1152921504606846976, (2900085116615 : ℚ) / 576460752303423488⟩, ⟨(-3997011296975 : ℚ) / 1152921504606846976, (124906603031 : ℚ) / 36028797018963968⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state115, box115⟩

end ABCFlow.Leg7Tangent.Q1
