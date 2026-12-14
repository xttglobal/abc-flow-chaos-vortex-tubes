/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-973951 : ℚ) / 1152921504606846976, (243485 : ℚ) / 288230376151711744⟩, ⟨(-49335 : ℚ) / 72057594037927936, (98671 : ℚ) / 144115188075855872⟩, ⟨(-77711 : ℚ) / 576460752303423488, (77711 : ℚ) / 576460752303423488⟩], ![⟨(-222166163 : ℚ) / 1152921504606846976, (111083079 : ℚ) / 576460752303423488⟩, ⟨(-22531597 : ℚ) / 144115188075855872, (180252769 : ℚ) / 1152921504606846976⟩, ⟨(-33149883 : ℚ) / 1152921504606846976, (16574941 : ℚ) / 576460752303423488⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state22, box22⟩

end ABCFlow.N0ReturnTangent.Q3
