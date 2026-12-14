/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-28559257 : ℚ) / 36028797018963968, (913896177 : ℚ) / 1152921504606846976⟩, ⟨(-265594077 : ℚ) / 1152921504606846976, (66398519 : ℚ) / 288230376151711744⟩, ⟨(-228327729 : ℚ) / 1152921504606846976, (228327727 : ℚ) / 1152921504606846976⟩], ![⟨(-7435301613 : ℚ) / 144115188075855872, (59482413133 : ℚ) / 1152921504606846976⟩, ⟨(-3812418465 : ℚ) / 1152921504606846976, (1906209235 : ℚ) / 576460752303423488⟩, ⟨(-1381234093 : ℚ) / 576460752303423488, (1381234093 : ℚ) / 576460752303423488⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state53, box53⟩

end ABCFlow.N0ReturnTangent.Q0
