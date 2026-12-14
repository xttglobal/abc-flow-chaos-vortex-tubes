/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State43
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-1237159551 : ℚ) / 1152921504606846976, (1237159439 : ℚ) / 1152921504606846976⟩, ⟨(-266825733 : ℚ) / 1152921504606846976, (266825719 : ℚ) / 1152921504606846976⟩, ⟨(-184080883 : ℚ) / 1152921504606846976, (92040441 : ℚ) / 576460752303423488⟩], ![⟨(-21430074953 : ℚ) / 144115188075855872, (85720299721 : ℚ) / 576460752303423488⟩, ⟨(-9981579909 : ℚ) / 576460752303423488, (4990789953 : ℚ) / 288230376151711744⟩, ⟨(-8217278569 : ℚ) / 1152921504606846976, (4108639285 : ℚ) / 576460752303423488⟩]]

def state43 : QuadraticTangentState := ⟨M0QuadraticTrace.state43, box43⟩

end ABCFlow.M0QuadraticTangentTrace
