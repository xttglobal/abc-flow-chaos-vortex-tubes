/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-11596576669 : ℚ) / 36028797018963968, (371090451451 : ℚ) / 1152921504606846976⟩, ⟨(-2973090373 : ℚ) / 9007199254740992, (380555567751 : ℚ) / 1152921504606846976⟩, ⟨(-341459285517 : ℚ) / 1152921504606846976, (85364821379 : ℚ) / 288230376151711744⟩], ![⟨(-1453075483177 : ℚ) / 576460752303423488, (2906150967609 : ℚ) / 1152921504606846976⟩, ⟨(-2622837891095 : ℚ) / 1152921504606846976, (81963684097 : ℚ) / 36028797018963968⟩, ⟨(-2252466630115 : ℚ) / 1152921504606846976, (1126233315055 : ℚ) / 576460752303423488⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state112, box112⟩

end ABCFlow.Leg4Tangent.Q3
