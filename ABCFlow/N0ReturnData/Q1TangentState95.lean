/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-170567776629 : ℚ) / 288230376151711744, (682271108273 : ℚ) / 1152921504606846976⟩, ⟨(-19612327941 : ℚ) / 288230376151711744, (39224655889 : ℚ) / 576460752303423488⟩, ⟨(-58361234873 : ℚ) / 1152921504606846976, (58361234863 : ℚ) / 1152921504606846976⟩], ![⟨(-5485651396133 : ℚ) / 1152921504606846976, (2742825699263 : ℚ) / 576460752303423488⟩, ⟨(-592882823901 : ℚ) / 1152921504606846976, (296441411945 : ℚ) / 576460752303423488⟩, ⟨(-217428942433 : ℚ) / 576460752303423488, (108714471219 : ℚ) / 288230376151711744⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state95, box95⟩

end ABCFlow.N0ReturnTangent.Q1
