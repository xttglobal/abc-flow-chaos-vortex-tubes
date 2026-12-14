/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-457577981 : ℚ) / 576460752303423488, (457578099 : ℚ) / 576460752303423488⟩, ⟨(-265707559 : ℚ) / 1152921504606846976, (265707569 : ℚ) / 1152921504606846976⟩, ⟨(-57146807 : ℚ) / 288230376151711744, (228587227 : ℚ) / 1152921504606846976⟩], ![⟨(-1862066545 : ℚ) / 36028797018963968, (59586128661 : ℚ) / 1152921504606846976⟩, ⟨(-3826175529 : ℚ) / 1152921504606846976, (3826175519 : ℚ) / 1152921504606846976⟩, ⟨(-346667483 : ℚ) / 144115188075855872, (346667483 : ℚ) / 144115188075855872⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state53, box53⟩

end ABCFlow.N0ReturnTangent.Q3
