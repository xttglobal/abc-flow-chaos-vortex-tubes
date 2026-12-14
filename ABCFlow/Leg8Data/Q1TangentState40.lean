/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-12897311 : ℚ) / 288230376151711744, (6448657 : ℚ) / 144115188075855872⟩, ⟨(-7130239 : ℚ) / 576460752303423488, (14260473 : ℚ) / 1152921504606846976⟩, ⟨(-7772145 : ℚ) / 1152921504606846976, (3886073 : ℚ) / 576460752303423488⟩], ![⟨(-6560430629 : ℚ) / 1152921504606846976, (6560430697 : ℚ) / 1152921504606846976⟩, ⟨(-595120743 : ℚ) / 576460752303423488, (1190241493 : ℚ) / 1152921504606846976⟩, ⟨(-384804849 : ℚ) / 1152921504606846976, (24050303 : ℚ) / 72057594037927936⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state40, box40⟩

end ABCFlow.Leg8Tangent.Q1
