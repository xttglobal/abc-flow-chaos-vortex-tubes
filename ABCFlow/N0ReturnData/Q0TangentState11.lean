/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-40727 : ℚ) / 288230376151711744, (40727 : ℚ) / 288230376151711744⟩, ⟨(-64399 : ℚ) / 576460752303423488, (32199 : ℚ) / 288230376151711744⟩, ⟨(-92859 : ℚ) / 1152921504606846976, (23215 : ℚ) / 288230376151711744⟩], ![⟨(-38145105 : ℚ) / 1152921504606846976, (19072553 : ℚ) / 576460752303423488⟩, ⟨(-30279645 : ℚ) / 1152921504606846976, (15139821 : ℚ) / 576460752303423488⟩, ⟨(-10948721 : ℚ) / 576460752303423488, (10948721 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state11, box11⟩

end ABCFlow.N0ReturnTangent.Q0
