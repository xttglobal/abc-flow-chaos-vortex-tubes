/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-1260548402295 : ℚ) / 576460752303423488, (630274200869 : ℚ) / 288230376151711744⟩, ⟨(-1034337561755 : ℚ) / 1152921504606846976, (258584390449 : ℚ) / 288230376151711744⟩, ⟨(-182189640925 : ℚ) / 576460752303423488, (364379281881 : ℚ) / 1152921504606846976⟩], ![⟨(-8583531836279 : ℚ) / 576460752303423488, (8583531836069 : ℚ) / 576460752303423488⟩, ⟨(-6881451959067 : ℚ) / 1152921504606846976, (1720362989753 : ℚ) / 288230376151711744⟩, ⟨(-2383150704021 : ℚ) / 1152921504606846976, (74473459499 : ℚ) / 36028797018963968⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state122, box122⟩

end ABCFlow.Leg4Tangent.Q0
