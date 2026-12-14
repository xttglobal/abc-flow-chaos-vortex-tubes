/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-72773232317 : ℚ) / 576460752303423488, (2274163505 : ℚ) / 18014398509481984⟩, ⟨(-55197127221 : ℚ) / 1152921504606846976, (13799281801 : ℚ) / 288230376151711744⟩, ⟨(-799352353 : ℚ) / 18014398509481984, (3197409413 : ℚ) / 72057594037927936⟩], ![⟨(-685301493773 : ℚ) / 576460752303423488, (685301494327 : ℚ) / 576460752303423488⟩, ⟨(-493243422931 : ℚ) / 1152921504606846976, (246621711467 : ℚ) / 576460752303423488⟩, ⟨(-456633424935 : ℚ) / 1152921504606846976, (57079178117 : ℚ) / 144115188075855872⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state84, box84⟩

end ABCFlow.Leg3Tangent.Q0
