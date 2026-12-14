/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-410498007601 : ℚ) / 1152921504606846976, (410498007931 : ℚ) / 1152921504606846976⟩, ⟨(-164285483147 : ℚ) / 576460752303423488, (328570966313 : ℚ) / 1152921504606846976⟩, ⟨(-250824372747 : ℚ) / 1152921504606846976, (250824372729 : ℚ) / 1152921504606846976⟩], ![⟨(-2918331732991 : ℚ) / 1152921504606846976, (91197866673 : ℚ) / 36028797018963968⟩, ⟨(-2044570418669 : ℚ) / 1152921504606846976, (1022285209331 : ℚ) / 576460752303423488⟩, ⟨(-1477791029921 : ℚ) / 1152921504606846976, (1477791029931 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state108, box108⟩

end ABCFlow.Leg8Tangent.Q3
