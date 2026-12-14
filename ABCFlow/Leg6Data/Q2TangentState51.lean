/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-523431111 : ℚ) / 1152921504606846976, (523431093 : ℚ) / 1152921504606846976⟩, ⟨(-60284899 : ℚ) / 1152921504606846976, (60284895 : ℚ) / 1152921504606846976⟩, ⟨(-135941447 : ℚ) / 1152921504606846976, (135941433 : ℚ) / 1152921504606846976⟩], ![⟨(-7920968187 : ℚ) / 576460752303423488, (15841936371 : ℚ) / 1152921504606846976⟩, ⟨(-916157423 : ℚ) / 576460752303423488, (1832314845 : ℚ) / 1152921504606846976⟩, ⟨(-4210074367 : ℚ) / 1152921504606846976, (526259295 : ℚ) / 144115188075855872⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state51, box51⟩

end ABCFlow.Leg6Tangent.Q2
