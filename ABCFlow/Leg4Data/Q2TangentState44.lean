/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-46181319 : ℚ) / 576460752303423488, (46181325 : ℚ) / 576460752303423488⟩, ⟨(-19415965 : ℚ) / 1152921504606846976, (19415959 : ℚ) / 1152921504606846976⟩, ⟨(-13913729 : ℚ) / 1152921504606846976, (108701 : ℚ) / 9007199254740992⟩], ![⟨(-12860146927 : ℚ) / 1152921504606846976, (12860146955 : ℚ) / 1152921504606846976⟩, ⟨(-322667603 : ℚ) / 288230376151711744, (645335203 : ℚ) / 576460752303423488⟩, ⟨(-16841453 : ℚ) / 36028797018963968, (538926495 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state44, box44⟩

end ABCFlow.Leg4Tangent.Q2
