/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-24234387281 : ℚ) / 288230376151711744, (96937550175 : ℚ) / 1152921504606846976⟩, ⟨(-27056033183 : ℚ) / 576460752303423488, (54112066377 : ℚ) / 1152921504606846976⟩, ⟨(-38359581427 : ℚ) / 576460752303423488, (76719162855 : ℚ) / 1152921504606846976⟩], ![⟨(-792275595143 : ℚ) / 1152921504606846976, (792275596243 : ℚ) / 1152921504606846976⟩, ⟨(-207498310841 : ℚ) / 576460752303423488, (414996621687 : ℚ) / 1152921504606846976⟩, ⟨(-36636691257 : ℚ) / 72057594037927936, (586187060133 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state79, box79⟩

end ABCFlow.Leg7Tangent.Q2
