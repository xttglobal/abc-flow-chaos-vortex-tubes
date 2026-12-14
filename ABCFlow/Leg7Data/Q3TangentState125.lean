/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-5894546530307 : ℚ) / 1152921504606846976, (368409158111 : ℚ) / 72057594037927936⟩, ⟨(-156786142993 : ℚ) / 144115188075855872, (1254289143957 : ℚ) / 1152921504606846976⟩, ⟨(-220305327837 : ℚ) / 576460752303423488, (440610655679 : ℚ) / 1152921504606846976⟩], ![⟨(-37754956185679 : ℚ) / 1152921504606846976, (37754956187107 : ℚ) / 1152921504606846976⟩, ⟨(-492827639549 : ℚ) / 72057594037927936, (492827639553 : ℚ) / 72057594037927936⟩, ⟨(-682116869357 : ℚ) / 288230376151711744, (2728467477469 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state125, box125⟩

end ABCFlow.Leg7Tangent.Q3
