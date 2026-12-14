/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-57687 : ℚ) / 1152921504606846976, (57687 : ℚ) / 1152921504606846976⟩, ⟨(-54111 : ℚ) / 1152921504606846976, (54109 : ℚ) / 1152921504606846976⟩, ⟨(-11881 : ℚ) / 288230376151711744, (11881 : ℚ) / 288230376151711744⟩], ![⟨(-3322475 : ℚ) / 288230376151711744, (13289899 : ℚ) / 1152921504606846976⟩, ⟨(-6268719 : ℚ) / 576460752303423488, (3134359 : ℚ) / 288230376151711744⟩, ⟨(-2757137 : ℚ) / 288230376151711744, (11028547 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state7, box7⟩

end ABCFlow.N0ReturnTangent.Q0
