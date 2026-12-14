/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-2787761827 : ℚ) / 576460752303423488, (2787761775 : ℚ) / 576460752303423488⟩, ⟨(-2829679745 : ℚ) / 576460752303423488, (22106873 : ℚ) / 4503599627370496⟩, ⟨(-1009204325 : ℚ) / 1152921504606846976, (504602163 : ℚ) / 576460752303423488⟩], ![⟨(-51961816287 : ℚ) / 576460752303423488, (12990454075 : ℚ) / 144115188075855872⟩, ⟨(-5651788211 : ℚ) / 72057594037927936, (11303576421 : ℚ) / 144115188075855872⟩, ⟨(-16161817337 : ℚ) / 1152921504606846976, (16161817339 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state87, box87⟩

end ABCFlow.Leg6Tangent.Q3
