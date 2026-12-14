/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-2728377670367 : ℚ) / 1152921504606846976, (2728377670679 : ℚ) / 1152921504606846976⟩, ⟨(-505767006259 : ℚ) / 576460752303423488, (1011534012517 : ℚ) / 1152921504606846976⟩, ⟨(-172929253221 : ℚ) / 576460752303423488, (86464626609 : ℚ) / 288230376151711744⟩], ![⟨(-8894920410615 : ℚ) / 576460752303423488, (8894920410135 : ℚ) / 576460752303423488⟩, ⟨(-3232714963197 : ℚ) / 576460752303423488, (3232714963193 : ℚ) / 576460752303423488⟩, ⟨(-543931480491 : ℚ) / 288230376151711744, (271965740245 : ℚ) / 144115188075855872⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state121, box121⟩

end ABCFlow.N0ReturnTangent.Q3
