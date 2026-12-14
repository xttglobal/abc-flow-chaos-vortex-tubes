/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-121669654733 : ℚ) / 72057594037927936, (973357237345 : ℚ) / 576460752303423488⟩, ⟨(-517306276499 : ℚ) / 576460752303423488, (1034612552999 : ℚ) / 1152921504606846976⟩, ⟨(-93433019693 : ℚ) / 288230376151711744, (186866039383 : ℚ) / 576460752303423488⟩], ![⟨(-6359655643031 : ℚ) / 576460752303423488, (12719311286467 : ℚ) / 1152921504606846976⟩, ⟨(-6607683136003 : ℚ) / 1152921504606846976, (825960391999 : ℚ) / 144115188075855872⟩, ⟨(-1173945808287 : ℚ) / 576460752303423488, (2347891616569 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state119, box119⟩

end ABCFlow.N0ReturnTangent.Q2
