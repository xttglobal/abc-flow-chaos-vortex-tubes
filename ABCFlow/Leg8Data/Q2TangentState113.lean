/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-65074806659 : ℚ) / 144115188075855872, (520598452569 : ℚ) / 1152921504606846976⟩, ⟨(-328519289297 : ℚ) / 576460752303423488, (657038578599 : ℚ) / 1152921504606846976⟩, ⟨(-487197833385 : ℚ) / 1152921504606846976, (243598916687 : ℚ) / 576460752303423488⟩], ![⟨(-1701651546101 : ℚ) / 576460752303423488, (1701651545971 : ℚ) / 576460752303423488⟩, ⟨(-3960795969357 : ℚ) / 1152921504606846976, (990198992341 : ℚ) / 288230376151711744⟩, ⟨(-1429851905707 : ℚ) / 576460752303423488, (1429851905701 : ℚ) / 576460752303423488⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state113, box113⟩

end ABCFlow.Leg8Tangent.Q2
