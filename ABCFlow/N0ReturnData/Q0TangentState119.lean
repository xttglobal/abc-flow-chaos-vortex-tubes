/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-965601144303 : ℚ) / 576460752303423488, (965601144295 : ℚ) / 576460752303423488⟩, ⟨(-1023613163965 : ℚ) / 1152921504606846976, (255903290985 : ℚ) / 288230376151711744⟩, ⟨(-184397907077 : ℚ) / 576460752303423488, (368795814137 : ℚ) / 1152921504606846976⟩], ![⟨(-12577266425515 : ℚ) / 1152921504606846976, (1572158303213 : ℚ) / 144115188075855872⟩, ⟨(-6515617147669 : ℚ) / 1152921504606846976, (3257808573849 : ℚ) / 576460752303423488⟩, ⟨(-2308930703055 : ℚ) / 1152921504606846976, (2308930703069 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state119, box119⟩

end ABCFlow.N0ReturnTangent.Q0
