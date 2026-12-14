/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-15456717 : ℚ) / 1152921504606846976, (15456727 : ℚ) / 1152921504606846976⟩, ⟨(-1661073 : ℚ) / 288230376151711744, (6644315 : ℚ) / 1152921504606846976⟩, ⟨(-1214493 : ℚ) / 576460752303423488, (1214493 : ℚ) / 576460752303423488⟩], ![⟨(-2594307549 : ℚ) / 1152921504606846976, (2594307505 : ℚ) / 1152921504606846976⟩, ⟨(-466752037 : ℚ) / 576460752303423488, (116688007 : ℚ) / 144115188075855872⟩, ⟨(-110692597 : ℚ) / 576460752303423488, (221385193 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state35, box35⟩

end ABCFlow.N0ReturnTangent.Q3
