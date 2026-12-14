/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-88538441931 : ℚ) / 576460752303423488, (44269220527 : ℚ) / 288230376151711744⟩, ⟨(-67449779105 : ℚ) / 1152921504606846976, (67449779105 : ℚ) / 1152921504606846976⟩, ⟨(-70032731799 : ℚ) / 1152921504606846976, (35016365897 : ℚ) / 576460752303423488⟩], ![⟨(-764503604767 : ℚ) / 576460752303423488, (764503605331 : ℚ) / 576460752303423488⟩, ⟨(-552219621341 : ℚ) / 1152921504606846976, (552219621345 : ℚ) / 1152921504606846976⟩, ⟨(-286372336685 : ℚ) / 576460752303423488, (143186168341 : ℚ) / 288230376151711744⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state85, box85⟩

end ABCFlow.Leg4Tangent.Q3
