/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-309948745227 : ℚ) / 1152921504606846976, (309948745655 : ℚ) / 1152921504606846976⟩, ⟨(-190347254563 : ℚ) / 576460752303423488, (190347254563 : ℚ) / 576460752303423488⟩, ⟨(-314767138205 : ℚ) / 1152921504606846976, (314767138177 : ℚ) / 1152921504606846976⟩], ![⟨(-1290381466515 : ℚ) / 576460752303423488, (1290381465973 : ℚ) / 576460752303423488⟩, ⟨(-2863662371601 : ℚ) / 1152921504606846976, (2863662371607 : ℚ) / 1152921504606846976⟩, ⟨(-2291886810727 : ℚ) / 1152921504606846976, (2291886810677 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state112, box112⟩

end ABCFlow.Leg3Tangent.Q3
