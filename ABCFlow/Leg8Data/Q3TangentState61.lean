/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-7383431749 : ℚ) / 1152921504606846976, (1845858055 : ℚ) / 288230376151711744⟩, ⟨(-497123603 : ℚ) / 144115188075855872, (3976988831 : ℚ) / 1152921504606846976⟩, ⟨(-1155345431 : ℚ) / 288230376151711744, (4621381723 : ℚ) / 1152921504606846976⟩], ![⟨(-186487937067 : ℚ) / 1152921504606846976, (186487937805 : ℚ) / 1152921504606846976⟩, ⟨(-2109196259 : ℚ) / 72057594037927936, (33747140149 : ℚ) / 1152921504606846976⟩, ⟨(-4818303379 : ℚ) / 144115188075855872, (38546427033 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state61, box61⟩

end ABCFlow.Leg8Tangent.Q3
