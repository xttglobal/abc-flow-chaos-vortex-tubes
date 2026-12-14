/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-65940570165 : ℚ) / 72057594037927936, (263762282191 : ℚ) / 288230376151711744⟩, ⟨(-130188941077 : ℚ) / 1152921504606846976, (65094470539 : ℚ) / 576460752303423488⟩, ⟨(-93227253867 : ℚ) / 1152921504606846976, (93227253869 : ℚ) / 1152921504606846976⟩], ![⟨(-4152358993141 : ℚ) / 576460752303423488, (519044874549 : ℚ) / 72057594037927936⟩, ⟨(-945430639529 : ℚ) / 1152921504606846976, (118178829939 : ℚ) / 144115188075855872⟩, ⟨(-330215276787 : ℚ) / 576460752303423488, (660430553589 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state98, box98⟩

end ABCFlow.Leg7Tangent.Q2
