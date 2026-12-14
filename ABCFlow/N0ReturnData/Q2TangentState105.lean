/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-13807949265 : ℚ) / 36028797018963968, (441854374203 : ℚ) / 1152921504606846976⟩, ⟨(-126740346277 : ℚ) / 576460752303423488, (253480692561 : ℚ) / 1152921504606846976⟩, ⟨(-15384477673 : ℚ) / 144115188075855872, (61537910691 : ℚ) / 576460752303423488⟩], ![⟨(-3439251135941 : ℚ) / 1152921504606846976, (429906392099 : ℚ) / 144115188075855872⟩, ⟨(-425292260723 : ℚ) / 288230376151711744, (1701169042889 : ℚ) / 1152921504606846976⟩, ⟨(-194990356387 : ℚ) / 288230376151711744, (389980712773 : ℚ) / 576460752303423488⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state105, box105⟩

end ABCFlow.N0ReturnTangent.Q2
