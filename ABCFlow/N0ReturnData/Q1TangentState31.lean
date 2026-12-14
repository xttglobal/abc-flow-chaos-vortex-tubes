/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-5732047 : ℚ) / 1152921504606846976, (5732057 : ℚ) / 1152921504606846976⟩, ⟨(-3725561 : ℚ) / 1152921504606846976, (1862787 : ℚ) / 576460752303423488⟩, ⟨(-247863 : ℚ) / 288230376151711744, (247863 : ℚ) / 288230376151711744⟩], ![⟨(-1115264525 : ℚ) / 1152921504606846976, (557632269 : ℚ) / 576460752303423488⟩, ⟨(-168752425 : ℚ) / 288230376151711744, (675009713 : ℚ) / 1152921504606846976⟩, ⟨(-131182269 : ℚ) / 1152921504606846976, (65591135 : ℚ) / 576460752303423488⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state31, box31⟩

end ABCFlow.N0ReturnTangent.Q1
