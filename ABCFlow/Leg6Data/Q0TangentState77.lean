/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-2680766357 : ℚ) / 1152921504606846976, (670191575 : ℚ) / 288230376151711744⟩, ⟨(-1148248807 : ℚ) / 1152921504606846976, (1148248815 : ℚ) / 1152921504606846976⟩, ⟨(-1043363013 : ℚ) / 1152921504606846976, (1043362997 : ℚ) / 1152921504606846976⟩], ![⟨(-30018788167 : ℚ) / 576460752303423488, (60037576271 : ℚ) / 1152921504606846976⟩, ⟨(-18302480337 : ℚ) / 1152921504606846976, (18302480331 : ℚ) / 1152921504606846976⟩, ⟨(-16649740319 : ℚ) / 1152921504606846976, (520304385 : ℚ) / 36028797018963968⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state77, box77⟩

end ABCFlow.Leg6Tangent.Q0
