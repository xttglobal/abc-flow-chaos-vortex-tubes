/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State185
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box185 : Fin 2 → JetChecker.Box := ![![⟨(-15442878579247 : ℚ) / 1152921504606846976, (482589955555 : ℚ) / 36028797018963968⟩, ⟨(-2799487844399 : ℚ) / 1152921504606846976, (2799487844377 : ℚ) / 1152921504606846976⟩, ⟨(-948211697481 : ℚ) / 576460752303423488, (237052924373 : ℚ) / 144115188075855872⟩], ![⟨(-42348014365321 : ℚ) / 576460752303423488, (5293501795645 : ℚ) / 72057594037927936⟩, ⟨(-6999183516047 : ℚ) / 576460752303423488, (6999183516045 : ℚ) / 576460752303423488⟩, ⟨(-9332069841369 : ℚ) / 1152921504606846976, (9332069841363 : ℚ) / 1152921504606846976⟩]]

def state185 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state185, box185⟩

end ABCFlow.Leg6Tangent.Q3
