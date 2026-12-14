/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-98582807 : ℚ) / 1152921504606846976, (98583053 : ℚ) / 1152921504606846976⟩, ⟨(-12080921 : ℚ) / 576460752303423488, (24161869 : ℚ) / 1152921504606846976⟩, ⟨(-7670663 : ℚ) / 576460752303423488, (15341325 : ℚ) / 1152921504606846976⟩], ![⟨(-5760034807 : ℚ) / 576460752303423488, (2880017467 : ℚ) / 288230376151711744⟩, ⟨(-1608865471 : ℚ) / 1152921504606846976, (804432747 : ℚ) / 576460752303423488⟩, ⟨(-614296131 : ℚ) / 1152921504606846976, (307148065 : ℚ) / 576460752303423488⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state43, box43⟩

end ABCFlow.Leg7Tangent.Q2
