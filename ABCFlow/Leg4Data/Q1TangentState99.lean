/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-394774422079 : ℚ) / 576460752303423488, (789548850267 : ℚ) / 1152921504606846976⟩, ⟨(-93959355817 : ℚ) / 1152921504606846976, (93959355823 : ℚ) / 1152921504606846976⟩, ⟨(-69086503823 : ℚ) / 1152921504606846976, (34543251913 : ℚ) / 576460752303423488⟩], ![⟨(-6687551123221 : ℚ) / 1152921504606846976, (6687551115503 : ℚ) / 1152921504606846976⟩, ⟨(-724164006581 : ℚ) / 1152921504606846976, (724164006577 : ℚ) / 1152921504606846976⟩, ⟨(-259568347265 : ℚ) / 576460752303423488, (259568347267 : ℚ) / 576460752303423488⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state99, box99⟩

end ABCFlow.Leg4Tangent.Q1
