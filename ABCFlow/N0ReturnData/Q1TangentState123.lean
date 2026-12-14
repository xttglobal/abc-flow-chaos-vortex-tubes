/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-3595943942589 : ℚ) / 1152921504606846976, (1797971971661 : ℚ) / 576460752303423488⟩, ⟨(-908215985635 : ℚ) / 1152921504606846976, (908215985615 : ℚ) / 1152921504606846976⟩, ⟨(-294531853635 : ℚ) / 1152921504606846976, (294531853617 : ℚ) / 1152921504606846976⟩], ![⟨(-23338780906371 : ℚ) / 1152921504606846976, (23338780907189 : ℚ) / 1152921504606846976⟩, ⟨(-2890744841787 : ℚ) / 576460752303423488, (1445372420901 : ℚ) / 288230376151711744⟩, ⟨(-461377821953 : ℚ) / 288230376151711744, (230688910979 : ℚ) / 144115188075855872⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state123, box123⟩

end ABCFlow.N0ReturnTangent.Q1
