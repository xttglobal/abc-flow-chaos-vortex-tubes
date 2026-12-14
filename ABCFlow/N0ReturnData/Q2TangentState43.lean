/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-92713289 : ℚ) / 1152921504606846976, (92713085 : ℚ) / 1152921504606846976⟩, ⟨(-2611565 : ℚ) / 144115188075855872, (2611563 : ℚ) / 144115188075855872⟩, ⟨(-14124871 : ℚ) / 1152921504606846976, (7062435 : ℚ) / 576460752303423488⟩], ![⟨(-10951408867 : ℚ) / 1152921504606846976, (10951408943 : ℚ) / 1152921504606846976⟩, ⟨(-1285344565 : ℚ) / 1152921504606846976, (1285344567 : ℚ) / 1152921504606846976⟩, ⟨(-248893 : ℚ) / 562949953421312, (509732863 : ℚ) / 1152921504606846976⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state43, box43⟩

end ABCFlow.N0ReturnTangent.Q2
