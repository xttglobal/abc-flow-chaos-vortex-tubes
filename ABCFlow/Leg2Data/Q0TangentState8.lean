/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-65869 : ℚ) / 1152921504606846976, (4117 : ℚ) / 72057594037927936⟩, ⟨(-16421 : ℚ) / 288230376151711744, (32841 : ℚ) / 576460752303423488⟩, ⟨(-47307 : ℚ) / 1152921504606846976, (23653 : ℚ) / 576460752303423488⟩], ![⟨(-1025185 : ℚ) / 72057594037927936, (16402961 : ℚ) / 1152921504606846976⟩, ⟨(-128477 : ℚ) / 9007199254740992, (16445057 : ℚ) / 1152921504606846976⟩, ⟨(-11867589 : ℚ) / 1152921504606846976, (11867589 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state8, box8⟩

end ABCFlow.Leg2Tangent.Q0
