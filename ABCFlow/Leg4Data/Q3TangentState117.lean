/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-425394090011 : ℚ) / 576460752303423488, (850788178555 : ℚ) / 1152921504606846976⟩, ⟨(-728784646557 : ℚ) / 1152921504606846976, (22774520205 : ℚ) / 36028797018963968⟩, ⟨(-396909126769 : ℚ) / 1152921504606846976, (24806820423 : ℚ) / 72057594037927936⟩], ![⟨(-3009077100201 : ℚ) / 576460752303423488, (6018154201339 : ℚ) / 1152921504606846976⟩, ⟨(-2449678303147 : ℚ) / 576460752303423488, (4899356606295 : ℚ) / 1152921504606846976⟩, ⟨(-2614442448015 : ℚ) / 1152921504606846976, (1307221224005 : ℚ) / 576460752303423488⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state117, box117⟩

end ABCFlow.Leg4Tangent.Q3
