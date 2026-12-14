/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State161
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box161 : Fin 2 → JetChecker.Box := ![![⟨(-3879931339527 : ℚ) / 1152921504606846976, (484991418503 : ℚ) / 144115188075855872⟩, ⟨(-476452257407 : ℚ) / 1152921504606846976, (476452257463 : ℚ) / 1152921504606846976⟩, ⟨(-8860204599 : ℚ) / 36028797018963968, (141763273587 : ℚ) / 576460752303423488⟩], ![⟨(-39034430016705 : ℚ) / 1152921504606846976, (1219825937747 : ℚ) / 36028797018963968⟩, ⟨(-2687708622677 : ℚ) / 1152921504606846976, (671927155661 : ℚ) / 288230376151711744⟩, ⟨(-733845509007 : ℚ) / 576460752303423488, (1467691018011 : ℚ) / 1152921504606846976⟩]]

def state161 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state161, box161⟩

end ABCFlow.Leg6Tangent.Q1
