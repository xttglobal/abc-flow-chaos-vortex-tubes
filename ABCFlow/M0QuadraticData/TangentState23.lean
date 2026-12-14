/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State23
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-937017 : ℚ) / 72057594037927936, (14992269 : ℚ) / 1152921504606846976⟩, ⟨(-6090559 : ℚ) / 576460752303423488, (12181111 : ℚ) / 1152921504606846976⟩, ⟨(-2376831 : ℚ) / 1152921504606846976, (2376833 : ℚ) / 1152921504606846976⟩], ![⟨(-3949292911 : ℚ) / 1152921504606846976, (3949292897 : ℚ) / 1152921504606846976⟩, ⟨(-3208555021 : ℚ) / 1152921504606846976, (3208555017 : ℚ) / 1152921504606846976⟩, ⟨(-575390723 : ℚ) / 1152921504606846976, (287695361 : ℚ) / 576460752303423488⟩]]

def state23 : QuadraticTangentState := ⟨M0QuadraticTrace.state23, box23⟩

end ABCFlow.M0QuadraticTangentTrace
