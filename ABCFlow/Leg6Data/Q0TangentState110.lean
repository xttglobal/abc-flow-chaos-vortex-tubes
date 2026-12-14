/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-168320476693 : ℚ) / 1152921504606846976, (168320478005 : ℚ) / 1152921504606846976⟩, ⟨(-7669192325 : ℚ) / 288230376151711744, (15338384809 : ℚ) / 576460752303423488⟩, ⟨(-3949739 : ℚ) / 9007199254740992, (505566591 : ℚ) / 1152921504606846976⟩], ![⟨(-1370371178309 : ℚ) / 576460752303423488, (1370371178205 : ℚ) / 576460752303423488⟩, ⟨(-486583327391 : ℚ) / 1152921504606846976, (243291663693 : ℚ) / 576460752303423488⟩, ⟨(-5179403017 : ℚ) / 1152921504606846976, (5179403017 : ℚ) / 1152921504606846976⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state110, box110⟩

end ABCFlow.Leg6Tangent.Q0
