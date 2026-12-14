/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-144048873607 : ℚ) / 288230376151711744, (576195499037 : ℚ) / 1152921504606846976⟩, ⟨(-82527654959 : ℚ) / 1152921504606846976, (82527654963 : ℚ) / 1152921504606846976⟩, ⟨(-50867315559 : ℚ) / 1152921504606846976, (50867315561 : ℚ) / 1152921504606846976⟩], ![⟨(-2457678082849 : ℚ) / 576460752303423488, (2457678079937 : ℚ) / 576460752303423488⟩, ⟨(-166993975519 : ℚ) / 288230376151711744, (667975902071 : ℚ) / 1152921504606846976⟩, ⟨(-409056631173 : ℚ) / 1152921504606846976, (409056631175 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state94, box94⟩

end ABCFlow.Leg4Tangent.Q1
