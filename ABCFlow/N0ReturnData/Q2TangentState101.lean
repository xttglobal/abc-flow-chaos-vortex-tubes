/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-635201024825 : ℚ) / 1152921504606846976, (635201021307 : ℚ) / 1152921504606846976⟩, ⟨(-153594533143 : ℚ) / 1152921504606846976, (153594533149 : ℚ) / 1152921504606846976⟩, ⟨(-36221534617 : ℚ) / 576460752303423488, (72443069233 : ℚ) / 1152921504606846976⟩], ![⟨(-1257247417345 : ℚ) / 288230376151711744, (2514494835349 : ℚ) / 576460752303423488⟩, ⟨(-1063023800035 : ℚ) / 1152921504606846976, (33219493751 : ℚ) / 36028797018963968⟩, ⟨(-474576524117 : ℚ) / 1152921504606846976, (118644131029 : ℚ) / 288230376151711744⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state101, box101⟩

end ABCFlow.N0ReturnTangent.Q2
