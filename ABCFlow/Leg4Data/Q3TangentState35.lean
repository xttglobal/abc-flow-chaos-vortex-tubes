/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-3133243 : ℚ) / 288230376151711744, (3133227 : ℚ) / 288230376151711744⟩, ⟨(-671309 : ℚ) / 144115188075855872, (5370431 : ℚ) / 1152921504606846976⟩, ⟨(-1959445 : ℚ) / 1152921504606846976, (1959443 : ℚ) / 1152921504606846976⟩], ![⟨(-2580113739 : ℚ) / 1152921504606846976, (322514223 : ℚ) / 144115188075855872⟩, ⟨(-57872987 : ℚ) / 72057594037927936, (925967801 : ℚ) / 1152921504606846976⟩, ⟨(-218858087 : ℚ) / 1152921504606846976, (218858087 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state35, box35⟩

end ABCFlow.Leg4Tangent.Q3
