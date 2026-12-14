/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-60003815 : ℚ) / 1152921504606846976, (30001905 : ℚ) / 576460752303423488⟩, ⟨(-15248885 : ℚ) / 1152921504606846976, (3812221 : ℚ) / 288230376151711744⟩, ⟨(-8991553 : ℚ) / 1152921504606846976, (4495777 : ℚ) / 576460752303423488⟩], ![⟨(-7763099923 : ℚ) / 1152921504606846976, (3881549979 : ℚ) / 576460752303423488⟩, ⟨(-300308263 : ℚ) / 288230376151711744, (1201233059 : ℚ) / 1152921504606846976⟩, ⟨(-415017311 : ℚ) / 1152921504606846976, (415017311 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state41, box41⟩

end ABCFlow.N0ReturnTangent.Q0
