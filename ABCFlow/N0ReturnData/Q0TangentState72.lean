/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-5306189749 : ℚ) / 288230376151711744, (5306189737 : ℚ) / 288230376151711744⟩, ⟨(-31844067033 : ℚ) / 1152921504606846976, (15922033515 : ℚ) / 576460752303423488⟩, ⟨(-12252667333 : ℚ) / 576460752303423488, (12252667331 : ℚ) / 576460752303423488⟩], ![⟨(-215626259917 : ℚ) / 1152921504606846976, (215626260139 : ℚ) / 1152921504606846976⟩, ⟨(-62123383917 : ℚ) / 288230376151711744, (62123383917 : ℚ) / 288230376151711744⟩, ⟨(-47497184781 : ℚ) / 288230376151711744, (94994369563 : ℚ) / 576460752303423488⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state72, box72⟩

end ABCFlow.N0ReturnTangent.Q0
