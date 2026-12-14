/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-18658059 : ℚ) / 288230376151711744, (37316031 : ℚ) / 576460752303423488⟩, ⟨(-17799841 : ℚ) / 1152921504606846976, (1112489 : ℚ) / 72057594037927936⟩, ⟨(-5626015 : ℚ) / 576460752303423488, (2813007 : ℚ) / 288230376151711744⟩], ![⟨(-9229685843 : ℚ) / 1152921504606846976, (9229685907 : ℚ) / 1152921504606846976⟩, ⟨(-311117723 : ℚ) / 288230376151711744, (1244470895 : ℚ) / 1152921504606846976⟩, ⟨(-115005249 : ℚ) / 288230376151711744, (230010497 : ℚ) / 576460752303423488⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state42, box42⟩

end ABCFlow.N0ReturnTangent.Q2
