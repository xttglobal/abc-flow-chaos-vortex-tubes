/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-19962275 : ℚ) / 1152921504606846976, (19962361 : ℚ) / 1152921504606846976⟩, ⟨(-7009037 : ℚ) / 1152921504606846976, (7009065 : ℚ) / 1152921504606846976⟩, ⟨(-3018805 : ℚ) / 1152921504606846976, (3018807 : ℚ) / 1152921504606846976⟩], ![⟨(-3780446763 : ℚ) / 1152921504606846976, (472555831 : ℚ) / 144115188075855872⟩, ⟨(-512175267 : ℚ) / 576460752303423488, (128043813 : ℚ) / 144115188075855872⟩, ⟨(-272145807 : ℚ) / 1152921504606846976, (272145807 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state37, box37⟩

end ABCFlow.Leg4Tangent.Q1
