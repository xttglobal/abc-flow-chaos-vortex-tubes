/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-2952969 : ℚ) / 1152921504606846976, (369121 : ℚ) / 144115188075855872⟩, ⟨(-2804419 : ℚ) / 1152921504606846976, (1402209 : ℚ) / 576460752303423488⟩, ⟨(-949303 : ℚ) / 1152921504606846976, (474651 : ℚ) / 576460752303423488⟩], ![⟨(-36469435 : ℚ) / 1152921504606846976, (2279339 : ℚ) / 72057594037927936⟩, ⟨(-34359795 : ℚ) / 1152921504606846976, (34359783 : ℚ) / 1152921504606846976⟩, ⟨(-13255363 : ℚ) / 1152921504606846976, (13255363 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state21, box21⟩

end ABCFlow.Leg6Tangent.Q0
