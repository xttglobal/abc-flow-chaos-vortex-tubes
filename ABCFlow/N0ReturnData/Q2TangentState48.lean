/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-69487193 : ℚ) / 288230376151711744, (277948323 : ℚ) / 1152921504606846976⟩, ⟨(-58703561 : ℚ) / 1152921504606846976, (14675887 : ℚ) / 288230376151711744⟩, ⟨(-49191559 : ℚ) / 1152921504606846976, (24595779 : ℚ) / 576460752303423488⟩], ![⟨(-25565634269 : ℚ) / 1152921504606846976, (25565634435 : ℚ) / 1152921504606846976⟩, ⟨(-432767557 : ℚ) / 288230376151711744, (216383779 : ℚ) / 144115188075855872⟩, ⟨(-955932505 : ℚ) / 1152921504606846976, (955932507 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state48, box48⟩

end ABCFlow.N0ReturnTangent.Q2
