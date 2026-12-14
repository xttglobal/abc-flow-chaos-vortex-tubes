/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-24461695519 : ℚ) / 288230376151711744, (97846782767 : ℚ) / 1152921504606846976⟩, ⟨(-8918522311 : ℚ) / 288230376151711744, (35674089553 : ℚ) / 1152921504606846976⟩, ⟨(-77637389 : ℚ) / 288230376151711744, (77637389 : ℚ) / 288230376151711744⟩], ![⟨(-195027909 : ℚ) / 140737488355328, (798834314909 : ℚ) / 576460752303423488⟩, ⟨(-568438168629 : ℚ) / 1152921504606846976, (568438168425 : ℚ) / 1152921504606846976⟩, ⟨(-3883027535 : ℚ) / 1152921504606846976, (1941513767 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state107, box107⟩

end ABCFlow.Leg6Tangent.Q1
