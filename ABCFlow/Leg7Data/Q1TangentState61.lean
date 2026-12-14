/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-7347557469 : ℚ) / 1152921504606846976, (7347552549 : ℚ) / 1152921504606846976⟩, ⟨(-3837747135 : ℚ) / 1152921504606846976, (1918873559 : ℚ) / 576460752303423488⟩, ⟨(-1983280955 : ℚ) / 576460752303423488, (3966561909 : ℚ) / 1152921504606846976⟩], ![⟨(-6675782413 : ℚ) / 36028797018963968, (53406259431 : ℚ) / 288230376151711744⟩, ⟨(-8938375867 : ℚ) / 288230376151711744, (17876751735 : ℚ) / 576460752303423488⟩, ⟨(-36318710019 : ℚ) / 1152921504606846976, (36318710021 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state61, box61⟩

end ABCFlow.Leg7Tangent.Q1
