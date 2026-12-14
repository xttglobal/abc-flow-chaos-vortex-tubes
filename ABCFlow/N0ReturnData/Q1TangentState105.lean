/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-439116762009 : ℚ) / 1152921504606846976, (439116763005 : ℚ) / 1152921504606846976⟩, ⟨(-252150943501 : ℚ) / 1152921504606846976, (126075471763 : ℚ) / 576460752303423488⟩, ⟨(-122535530475 : ℚ) / 1152921504606846976, (61267765233 : ℚ) / 576460752303423488⟩], ![⟨(-213369235235 : ℚ) / 72057594037927936, (1706953882557 : ℚ) / 576460752303423488⟩, ⟨(-1689564081535 : ℚ) / 1152921504606846976, (422391020379 : ℚ) / 288230376151711744⟩, ⟨(-387600007751 : ℚ) / 576460752303423488, (96900001939 : ℚ) / 144115188075855872⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state105, box105⟩

end ABCFlow.N0ReturnTangent.Q1
