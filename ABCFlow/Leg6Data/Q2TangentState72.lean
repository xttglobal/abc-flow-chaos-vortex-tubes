/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-1213100363 : ℚ) / 576460752303423488, (1213100325 : ℚ) / 576460752303423488⟩, ⟨(-646900005 : ℚ) / 1152921504606846976, (161725001 : ℚ) / 288230376151711744⟩, ⟨(-675668065 : ℚ) / 1152921504606846976, (675668051 : ℚ) / 1152921504606846976⟩], ![⟨(-8115798269 : ℚ) / 144115188075855872, (16231596535 : ℚ) / 288230376151711744⟩, ⟨(-5207750897 : ℚ) / 576460752303423488, (325484431 : ℚ) / 36028797018963968⟩, ⟨(-10912984351 : ℚ) / 1152921504606846976, (10912984343 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state72, box72⟩

end ABCFlow.Leg6Tangent.Q2
