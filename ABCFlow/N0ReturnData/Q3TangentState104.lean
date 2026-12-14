/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-488610120045 : ℚ) / 1152921504606846976, (122152530175 : ℚ) / 288230376151711744⟩, ⟨(-235361239429 : ℚ) / 1152921504606846976, (235361239439 : ℚ) / 1152921504606846976⟩, ⟨(-52736990395 : ℚ) / 576460752303423488, (105473980787 : ℚ) / 1152921504606846976⟩], ![⟨(-1913365225399 : ℚ) / 576460752303423488, (3826730448731 : ℚ) / 1152921504606846976⟩, ⟨(-198753430957 : ℚ) / 144115188075855872, (397506861913 : ℚ) / 288230376151711744⟩, ⟨(-672388139149 : ℚ) / 1152921504606846976, (168097034787 : ℚ) / 288230376151711744⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state104, box104⟩

end ABCFlow.N0ReturnTangent.Q3
