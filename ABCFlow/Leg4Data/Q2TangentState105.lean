/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-571858719545 : ℚ) / 1152921504606846976, (285929359865 : ℚ) / 576460752303423488⟩, ⟨(-112460723919 : ℚ) / 576460752303423488, (28115180979 : ℚ) / 144115188075855872⟩, ⟨(-48456069633 : ℚ) / 576460752303423488, (24228034817 : ℚ) / 288230376151711744⟩], ![⟨(-1187608769517 : ℚ) / 288230376151711744, (4750435078495 : ℚ) / 1152921504606846976⟩, ⟨(-199871736353 : ℚ) / 144115188075855872, (799486945421 : ℚ) / 576460752303423488⟩, ⟨(-324599686547 : ℚ) / 576460752303423488, (20287480409 : ℚ) / 36028797018963968⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state105, box105⟩

end ABCFlow.Leg4Tangent.Q2
