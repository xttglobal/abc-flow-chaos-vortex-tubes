/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-105160692393 : ℚ) / 576460752303423488, (210321385051 : ℚ) / 1152921504606846976⟩, ⟨(-80025095499 : ℚ) / 1152921504606846976, (20006273877 : ℚ) / 288230376151711744⟩, ⟨(-18321947303 : ℚ) / 288230376151711744, (36643894603 : ℚ) / 576460752303423488⟩], ![⟨(-1596332875109 : ℚ) / 1152921504606846976, (99770804721 : ℚ) / 72057594037927936⟩, ⟨(-579970524037 : ℚ) / 1152921504606846976, (289985262017 : ℚ) / 576460752303423488⟩, ⟨(-530572786511 : ℚ) / 1152921504606846976, (530572786521 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state84, box84⟩

end ABCFlow.Leg8Tangent.Q3
