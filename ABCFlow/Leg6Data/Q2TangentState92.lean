/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-3955050995 : ℚ) / 576460752303423488, (7910101957 : ℚ) / 1152921504606846976⟩, ⟨(-2455319795 : ℚ) / 288230376151711744, (9821279305 : ℚ) / 1152921504606846976⟩, ⟨(-456195189 : ℚ) / 1152921504606846976, (228097591 : ℚ) / 576460752303423488⟩], ![⟨(-36147929523 : ℚ) / 288230376151711744, (18073964763 : ℚ) / 144115188075855872⟩, ⟨(-78517765859 : ℚ) / 576460752303423488, (78517765893 : ℚ) / 576460752303423488⟩, ⟨(-1832780245 : ℚ) / 288230376151711744, (458195061 : ℚ) / 72057594037927936⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state92, box92⟩

end ABCFlow.Leg6Tangent.Q2
