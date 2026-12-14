/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-558670799 : ℚ) / 1152921504606846976, (139667519 : ℚ) / 288230376151711744⟩, ⟨(-137346923 : ℚ) / 1152921504606846976, (137346911 : ℚ) / 1152921504606846976⟩, ⟨(-120041599 : ℚ) / 1152921504606846976, (120041599 : ℚ) / 1152921504606846976⟩], ![⟨(-10625114651 : ℚ) / 288230376151711744, (10625114717 : ℚ) / 288230376151711744⟩, ⟨(-2547381221 : ℚ) / 1152921504606846976, (2547381223 : ℚ) / 1152921504606846976⟩, ⟨(-848548367 : ℚ) / 576460752303423488, (1697096735 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state51, box51⟩

end ABCFlow.N0ReturnTangent.Q2
