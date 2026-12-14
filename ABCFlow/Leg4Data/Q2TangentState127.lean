/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-5094707436005 : ℚ) / 1152921504606846976, (5094707436155 : ℚ) / 1152921504606846976⟩, ⟨(-821768585795 : ℚ) / 1152921504606846976, (410884292897 : ℚ) / 576460752303423488⟩, ⟨(-123692423225 : ℚ) / 576460752303423488, (61846211613 : ℚ) / 288230376151711744⟩], ![⟨(-542287619403 : ℚ) / 18014398509481984, (8676601910543 : ℚ) / 288230376151711744⟩, ⟨(-2737944305885 : ℚ) / 576460752303423488, (2737944305877 : ℚ) / 576460752303423488⟩, ⟨(-810189630643 : ℚ) / 576460752303423488, (405094815319 : ℚ) / 288230376151711744⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state127, box127⟩

end ABCFlow.Leg4Tangent.Q2
