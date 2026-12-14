/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-6866285241 : ℚ) / 576460752303423488, (1716571301 : ℚ) / 144115188075855872⟩, ⟨(-17613205307 : ℚ) / 1152921504606846976, (4403301327 : ℚ) / 288230376151711744⟩, ⟨(-7964563891 : ℚ) / 576460752303423488, (3982281945 : ℚ) / 288230376151711744⟩], ![⟨(-189339715327 : ℚ) / 1152921504606846976, (5916866115 : ℚ) / 36028797018963968⟩, ⟨(-138702791095 : ℚ) / 1152921504606846976, (17337848887 : ℚ) / 144115188075855872⟩, ⟨(-124662517619 : ℚ) / 1152921504606846976, (31165629405 : ℚ) / 288230376151711744⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state68, box68⟩

end ABCFlow.N0ReturnTangent.Q0
