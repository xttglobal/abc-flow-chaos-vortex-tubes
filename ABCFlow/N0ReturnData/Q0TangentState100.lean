/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-672187348201 : ℚ) / 1152921504606846976, (168046836997 : ℚ) / 288230376151711744⟩, ⟨(-30745254459 : ℚ) / 288230376151711744, (61490508921 : ℚ) / 576460752303423488⟩, ⟨(-69380819547 : ℚ) / 1152921504606846976, (69380819541 : ℚ) / 1152921504606846976⟩], ![⟨(-2664193170713 : ℚ) / 576460752303423488, (5328386342313 : ℚ) / 1152921504606846976⟩, ⟨(-429690748977 : ℚ) / 576460752303423488, (214845374489 : ℚ) / 288230376151711744⟩, ⟨(-461084360273 : ℚ) / 1152921504606846976, (115271090069 : ℚ) / 288230376151711744⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state100, box100⟩

end ABCFlow.N0ReturnTangent.Q0
