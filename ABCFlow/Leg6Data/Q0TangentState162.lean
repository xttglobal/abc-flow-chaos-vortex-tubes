/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State162
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box162 : Fin 2 → JetChecker.Box := ![![⟨(-1787725825971 : ℚ) / 576460752303423488, (3575451660415 : ℚ) / 1152921504606846976⟩, ⟨(-594704356033 : ℚ) / 1152921504606846976, (594704356105 : ℚ) / 1152921504606846976⟩, ⟨(-37086948183 : ℚ) / 144115188075855872, (296695585467 : ℚ) / 1152921504606846976⟩], ![⟨(-8948965243215 : ℚ) / 288230376151711744, (17897930485685 : ℚ) / 576460752303423488⟩, ⟨(-1652496724813 : ℚ) / 576460752303423488, (1652496724811 : ℚ) / 576460752303423488⟩, ⟨(-1509541527421 : ℚ) / 1152921504606846976, (1509541527419 : ℚ) / 1152921504606846976⟩]]

def state162 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state162, box162⟩

end ABCFlow.Leg6Tangent.Q0
