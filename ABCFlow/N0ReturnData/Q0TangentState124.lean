/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-2049646465655 : ℚ) / 576460752303423488, (2049646465653 : ℚ) / 576460752303423488⟩, ⟨(-855268838351 : ℚ) / 1152921504606846976, (427634419163 : ℚ) / 576460752303423488⟩, ⟨(-133405819325 : ℚ) / 576460752303423488, (266811638637 : ℚ) / 1152921504606846976⟩], ![⟨(-26553023734801 : ℚ) / 1152921504606846976, (26553023735089 : ℚ) / 1152921504606846976⟩, ⟨(-5433333834431 : ℚ) / 1152921504606846976, (679166729307 : ℚ) / 144115188075855872⟩, ⟨(-834159342865 : ℚ) / 576460752303423488, (1668318685739 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state124, box124⟩

end ABCFlow.N0ReturnTangent.Q0
