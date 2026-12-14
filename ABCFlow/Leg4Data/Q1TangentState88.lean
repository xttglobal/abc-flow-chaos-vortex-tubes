/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-135371938915 : ℚ) / 576460752303423488, (270743880187 : ℚ) / 1152921504606846976⟩, ⟨(-78989275813 : ℚ) / 1152921504606846976, (78989275817 : ℚ) / 1152921504606846976⟩, ⟨(-58032716511 : ℚ) / 1152921504606846976, (14508179127 : ℚ) / 288230376151711744⟩], ![⟨(-1160835093331 : ℚ) / 576460752303423488, (580417545921 : ℚ) / 288230376151711744⟩, ⟨(-322155543345 : ℚ) / 576460752303423488, (644311086685 : ℚ) / 1152921504606846976⟩, ⟨(-236486963533 : ℚ) / 576460752303423488, (14780435221 : ℚ) / 36028797018963968⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state88, box88⟩

end ABCFlow.Leg4Tangent.Q1
