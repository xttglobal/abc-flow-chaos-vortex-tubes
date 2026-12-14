/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-3431318912871 : ℚ) / 1152921504606846976, (3431318910653 : ℚ) / 1152921504606846976⟩, ⟨(-970139343445 : ℚ) / 1152921504606846976, (121267417931 : ℚ) / 144115188075855872⟩, ⟨(-329215343805 : ℚ) / 1152921504606846976, (329215343805 : ℚ) / 1152921504606846976⟩], ![⟨(-23445994877043 : ℚ) / 1152921504606846976, (11722997439227 : ℚ) / 576460752303423488⟩, ⟨(-6486327392191 : ℚ) / 1152921504606846976, (6486327392189 : ℚ) / 1152921504606846976⟩, ⟨(-1082317075097 : ℚ) / 576460752303423488, (2164634150189 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state124, box124⟩

end ABCFlow.Leg4Tangent.Q3
