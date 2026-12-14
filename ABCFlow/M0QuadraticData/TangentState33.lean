/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State33
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-126064911 : ℚ) / 1152921504606846976, (63032445 : ℚ) / 576460752303423488⟩, ⟨(-66609711 : ℚ) / 1152921504606846976, (2081553 : ℚ) / 36028797018963968⟩, ⟨(-5253839 : ℚ) / 288230376151711744, (10507677 : ℚ) / 576460752303423488⟩], ![⟨(-26555943447 : ℚ) / 1152921504606846976, (1659746463 : ℚ) / 72057594037927936⟩, ⟨(-6269773471 : ℚ) / 576460752303423488, (12539546935 : ℚ) / 1152921504606846976⟩, ⟨(-2751867689 : ℚ) / 1152921504606846976, (343983461 : ℚ) / 144115188075855872⟩]]

def state33 : QuadraticTangentState := ⟨M0QuadraticTrace.state33, box33⟩

end ABCFlow.M0QuadraticTangentTrace
