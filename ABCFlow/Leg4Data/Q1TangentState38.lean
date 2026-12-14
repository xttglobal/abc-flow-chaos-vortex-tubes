/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-6255991 : ℚ) / 288230376151711744, (12512033 : ℚ) / 576460752303423488⟩, ⟨(-1001649 : ℚ) / 144115188075855872, (2003305 : ℚ) / 288230376151711744⟩, ⟨(-935493 : ℚ) / 288230376151711744, (3741973 : ℚ) / 1152921504606846976⟩], ![⟨(-4540551773 : ℚ) / 1152921504606846976, (4540551637 : ℚ) / 1152921504606846976⟩, ⟨(-534090737 : ℚ) / 576460752303423488, (1068181445 : ℚ) / 1152921504606846976⟩, ⟨(-301556563 : ℚ) / 1152921504606846976, (75389141 : ℚ) / 288230376151711744⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state38, box38⟩

end ABCFlow.Leg4Tangent.Q1
