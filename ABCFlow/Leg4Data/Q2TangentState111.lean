/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-2868226017 : ℚ) / 9007199254740992, (183566465135 : ℚ) / 576460752303423488⟩, ⟨(-165481365421 : ℚ) / 576460752303423488, (330962730833 : ℚ) / 1152921504606846976⟩, ⟨(-288694065259 : ℚ) / 1152921504606846976, (144347032631 : ℚ) / 576460752303423488⟩], ![⟨(-1457604348719 : ℚ) / 576460752303423488, (728802174413 : ℚ) / 288230376151711744⟩, ⟨(-1146126225089 : ℚ) / 576460752303423488, (2292252450199 : ℚ) / 1152921504606846976⟩, ⟨(-1901474683011 : ℚ) / 1152921504606846976, (1901474682993 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state111, box111⟩

end ABCFlow.Leg4Tangent.Q2
