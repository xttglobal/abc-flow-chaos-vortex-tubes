/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-628841526723 : ℚ) / 1152921504606846976, (314420762777 : ℚ) / 576460752303423488⟩, ⟨(-72884407585 : ℚ) / 1152921504606846976, (9110550947 : ℚ) / 144115188075855872⟩, ⟨(-54285036969 : ℚ) / 1152921504606846976, (54285036973 : ℚ) / 1152921504606846976⟩], ![⟨(-2734016366939 : ℚ) / 576460752303423488, (1367008183679 : ℚ) / 288230376151711744⟩, ⟨(-588277757841 : ℚ) / 1152921504606846976, (588277757823 : ℚ) / 1152921504606846976⟩, ⟨(-430289230427 : ℚ) / 1152921504606846976, (430289230439 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state96, box96⟩

end ABCFlow.Leg2Tangent.Q0
