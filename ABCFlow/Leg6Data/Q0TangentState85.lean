/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-5205706817 : ℚ) / 1152921504606846976, (2602853381 : ℚ) / 576460752303423488⟩, ⟨(-2211741947 : ℚ) / 576460752303423488, (4423483941 : ℚ) / 1152921504606846976⟩, ⟨(-1321495345 : ℚ) / 1152921504606846976, (41296729 : ℚ) / 36028797018963968⟩], ![⟨(-97839558567 : ℚ) / 1152921504606846976, (12229944815 : ℚ) / 144115188075855872⟩, ⟨(-35316649145 : ℚ) / 576460752303423488, (70633298287 : ℚ) / 1152921504606846976⟩, ⟨(-21127629855 : ℚ) / 1152921504606846976, (21127629853 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state85, box85⟩

end ABCFlow.Leg6Tangent.Q0
