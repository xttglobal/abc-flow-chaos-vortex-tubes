/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-33042511 : ℚ) / 1152921504606846976, (16521225 : ℚ) / 576460752303423488⟩, ⟨(-10778813 : ℚ) / 1152921504606846976, (10778797 : ℚ) / 1152921504606846976⟩, ⟨(-2511955 : ℚ) / 576460752303423488, (2511955 : ℚ) / 576460752303423488⟩], ![⟨(-286971045 : ℚ) / 72057594037927936, (4591536703 : ℚ) / 1152921504606846976⟩, ⟨(-138071207 : ℚ) / 144115188075855872, (276142409 : ℚ) / 288230376151711744⟩, ⟨(-314068307 : ℚ) / 1152921504606846976, (78517077 : ℚ) / 288230376151711744⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state38, box38⟩

end ABCFlow.Leg8Tangent.Q2
