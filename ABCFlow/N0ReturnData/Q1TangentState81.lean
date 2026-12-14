/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-56267139199 : ℚ) / 576460752303423488, (112534278797 : ℚ) / 1152921504606846976⟩, ⟨(-49027522967 : ℚ) / 1152921504606846976, (49027522981 : ℚ) / 1152921504606846976⟩, ⟨(-33188654687 : ℚ) / 576460752303423488, (66377309361 : ℚ) / 1152921504606846976⟩], ![⟨(-230206932023 : ℚ) / 288230376151711744, (460413864307 : ℚ) / 576460752303423488⟩, ⟨(-380316678809 : ℚ) / 1152921504606846976, (380316678803 : ℚ) / 1152921504606846976⟩, ⟨(-513932087137 : ℚ) / 1152921504606846976, (513932087153 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state81, box81⟩

end ABCFlow.N0ReturnTangent.Q1
