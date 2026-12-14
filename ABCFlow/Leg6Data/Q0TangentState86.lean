/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-5401255119 : ℚ) / 1152921504606846976, (675156883 : ℚ) / 144115188075855872⟩, ⟨(-2506340741 : ℚ) / 576460752303423488, (78323149 : ℚ) / 18014398509481984⟩, ⟨(-1163572573 : ℚ) / 1152921504606846976, (581786279 : ℚ) / 576460752303423488⟩], ![⟨(-12631476517 : ℚ) / 144115188075855872, (101051812089 : ℚ) / 1152921504606846976⟩, ⟨(-80062125135 : ℚ) / 1152921504606846976, (20015531283 : ℚ) / 288230376151711744⟩, ⟨(-1163442041 : ℚ) / 72057594037927936, (9307536327 : ℚ) / 576460752303423488⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state86, box86⟩

end ABCFlow.Leg6Tangent.Q0
