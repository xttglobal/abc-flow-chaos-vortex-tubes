/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-433945403703 : ℚ) / 1152921504606846976, (108486351317 : ℚ) / 288230376151711744⟩, ⟨(-133009508569 : ℚ) / 288230376151711744, (532038034285 : ℚ) / 1152921504606846976⟩, ⟨(-418247830611 : ℚ) / 1152921504606846976, (418247830621 : ℚ) / 1152921504606846976⟩], ![⟨(-3251397825591 : ℚ) / 1152921504606846976, (3251397823613 : ℚ) / 1152921504606846976⟩, ⟨(-1801431113115 : ℚ) / 576460752303423488, (225178889139 : ℚ) / 72057594037927936⟩, ⟨(-1373223233367 : ℚ) / 576460752303423488, (1373223233369 : ℚ) / 576460752303423488⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state114, box114⟩

end ABCFlow.Leg4Tangent.Q1
