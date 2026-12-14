/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-76057075 : ℚ) / 1152921504606846976, (76057063 : ℚ) / 1152921504606846976⟩, ⟨(-3876261 : ℚ) / 72057594037927936, (15505041 : ℚ) / 288230376151711744⟩, ⟨(-39522437 : ℚ) / 1152921504606846976, (19761219 : ℚ) / 576460752303423488⟩], ![⟨(-2102913451 : ℚ) / 1152921504606846976, (2102913457 : ℚ) / 1152921504606846976⟩, ⟨(-1802710761 : ℚ) / 1152921504606846976, (225338851 : ℚ) / 144115188075855872⟩, ⟨(-37885523 : ℚ) / 36028797018963968, (606168369 : ℚ) / 576460752303423488⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state37, box37⟩

end ABCFlow.Leg6Tangent.Q1
