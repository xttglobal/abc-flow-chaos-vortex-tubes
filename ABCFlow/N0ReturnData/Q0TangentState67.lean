/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-3272178531 : ℚ) / 288230376151711744, (6544357021 : ℚ) / 576460752303423488⟩, ⟨(-7454544047 : ℚ) / 576460752303423488, (7454544047 : ℚ) / 576460752303423488⟩, ⟨(-6791408113 : ℚ) / 576460752303423488, (13582816225 : ℚ) / 1152921504606846976⟩], ![⟨(-194724657363 : ℚ) / 1152921504606846976, (194724657759 : ℚ) / 1152921504606846976⟩, ⟨(-29516397451 : ℚ) / 288230376151711744, (118065589805 : ℚ) / 1152921504606846976⟩, ⟨(-13367522909 : ℚ) / 144115188075855872, (106940183273 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state67, box67⟩

end ABCFlow.N0ReturnTangent.Q0
