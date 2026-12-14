/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-370493223051 : ℚ) / 576460752303423488, (370493223417 : ℚ) / 576460752303423488⟩, ⟨(-87397148159 : ℚ) / 576460752303423488, (174794296329 : ℚ) / 1152921504606846976⟩, ⟨(-84301276769 : ℚ) / 1152921504606846976, (84301276763 : ℚ) / 1152921504606846976⟩], ![⟨(-5474419749663 : ℚ) / 1152921504606846976, (5474419750865 : ℚ) / 1152921504606846976⟩, ⟨(-70745505985 : ℚ) / 72057594037927936, (1131928095755 : ℚ) / 1152921504606846976⟩, ⟨(-129261333727 : ℚ) / 288230376151711744, (4039416679 : ℚ) / 9007199254740992⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state101, box101⟩

end ABCFlow.Leg8Tangent.Q3
