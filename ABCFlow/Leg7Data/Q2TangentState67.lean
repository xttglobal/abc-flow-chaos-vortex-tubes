/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-17817368583 : ℚ) / 1152921504606846976, (17817371359 : ℚ) / 1152921504606846976⟩, ⟨(-4703180647 : ℚ) / 288230376151711744, (9406361299 : ℚ) / 576460752303423488⟩, ⟨(-15724680831 : ℚ) / 1152921504606846976, (15724680833 : ℚ) / 1152921504606846976⟩], ![⟨(-272255018329 : ℚ) / 1152921504606846976, (272255021205 : ℚ) / 1152921504606846976⟩, ⟨(-148603051861 : ℚ) / 1152921504606846976, (74301525935 : ℚ) / 576460752303423488⟩, ⟨(-30899865463 : ℚ) / 288230376151711744, (123599461855 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state67, box67⟩

end ABCFlow.Leg7Tangent.Q2
