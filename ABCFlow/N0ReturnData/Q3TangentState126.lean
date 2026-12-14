/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-2683598256359 : ℚ) / 576460752303423488, (2683598256635 : ℚ) / 576460752303423488⟩, ⟨(-779765132257 : ℚ) / 1152921504606846976, (779765132255 : ℚ) / 1152921504606846976⟩, ⟨(-221039807633 : ℚ) / 1152921504606846976, (221039807629 : ℚ) / 1152921504606846976⟩], ![⟨(-34918182245809 : ℚ) / 1152921504606846976, (17459091122055 : ℚ) / 576460752303423488⟩, ⟨(-4974648113873 : ℚ) / 1152921504606846976, (4974648113865 : ℚ) / 1152921504606846976⟩, ⟨(-173474417845 : ℚ) / 144115188075855872, (693897671379 : ℚ) / 576460752303423488⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state126, box126⟩

end ABCFlow.N0ReturnTangent.Q3
