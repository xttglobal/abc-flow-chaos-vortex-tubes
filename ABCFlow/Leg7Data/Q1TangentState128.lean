/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-8273519109265 : ℚ) / 1152921504606846976, (8273519104243 : ℚ) / 1152921504606846976⟩, ⟨(-133758195365 : ℚ) / 144115188075855872, (1070065562897 : ℚ) / 1152921504606846976⟩, ⟨(-81400273113 : ℚ) / 288230376151711744, (81400273111 : ℚ) / 288230376151711744⟩], ![⟨(-52768977379263 : ℚ) / 1152921504606846976, (13192244344927 : ℚ) / 288230376151711744⟩, ⟨(-6693162241111 : ℚ) / 1152921504606846976, (6693162241127 : ℚ) / 1152921504606846976⟩, ⟨(-2004989836783 : ℚ) / 1152921504606846976, (2004989836793 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state128, box128⟩

end ABCFlow.Leg7Tangent.Q1
