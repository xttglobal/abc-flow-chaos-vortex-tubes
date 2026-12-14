/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1583155910329 : ℚ) / 1152921504606846976, (12368405553 : ℚ) / 9007199254740992⟩, ⟨(-491511973377 : ℚ) / 576460752303423488, (983023946733 : ℚ) / 1152921504606846976⟩, ⟨(-374831357011 : ℚ) / 1152921504606846976, (374831356987 : ℚ) / 1152921504606846976⟩], ![⟨(-10365296184459 : ℚ) / 1152921504606846976, (10365296185009 : ℚ) / 1152921504606846976⟩, ⟨(-6271418535515 : ℚ) / 1152921504606846976, (1567854633885 : ℚ) / 288230376151711744⟩, ⟨(-2351098065655 : ℚ) / 1152921504606846976, (2351098065681 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state118, box118⟩

end ABCFlow.N0ReturnTangent.Q1
