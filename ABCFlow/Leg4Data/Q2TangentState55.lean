/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-588647275 : ℚ) / 576460752303423488, (1177294615 : ℚ) / 1152921504606846976⟩, ⟨(-187398881 : ℚ) / 576460752303423488, (5856215 : ℚ) / 18014398509481984⟩, ⟨(-320471725 : ℚ) / 1152921504606846976, (320471725 : ℚ) / 1152921504606846976⟩], ![⟨(-1286728549 : ℚ) / 18014398509481984, (41175313651 : ℚ) / 576460752303423488⟩, ⟨(-40634885 : ℚ) / 9007199254740992, (2600632639 : ℚ) / 576460752303423488⟩, ⟨(-989811531 : ℚ) / 288230376151711744, (989811531 : ℚ) / 288230376151711744⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state55, box55⟩

end ABCFlow.Leg4Tangent.Q2
