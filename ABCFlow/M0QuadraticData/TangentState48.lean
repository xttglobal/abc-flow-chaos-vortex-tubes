/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State48
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-3647683129 : ℚ) / 1152921504606846976, (3647682883 : ℚ) / 1152921504606846976⟩, ⟨(-347243145 : ℚ) / 576460752303423488, (347243139 : ℚ) / 576460752303423488⟩, ⟨(-300465811 : ℚ) / 576460752303423488, (150232905 : ℚ) / 288230376151711744⟩], ![⟨(-200712568617 : ℚ) / 576460752303423488, (401425136835 : ℚ) / 1152921504606846976⟩, ⟨(-6493859947 : ℚ) / 288230376151711744, (25975439783 : ℚ) / 1152921504606846976⟩, ⟨(-14949289753 : ℚ) / 1152921504606846976, (14949289753 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨M0QuadraticTrace.state48, box48⟩

end ABCFlow.M0QuadraticTangentTrace
