/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-2100032238831 : ℚ) / 576460752303423488, (4200064478671 : ℚ) / 1152921504606846976⟩, ⟨(-78118685769 : ℚ) / 144115188075855872, (624949486117 : ℚ) / 1152921504606846976⟩, ⟨(-44598856371 : ℚ) / 288230376151711744, (44598856367 : ℚ) / 288230376151711744⟩], ![⟨(-15797045660905 : ℚ) / 576460752303423488, (31594091319953 : ℚ) / 1152921504606846976⟩, ⟨(-2303451342489 : ℚ) / 576460752303423488, (2303451342463 : ℚ) / 576460752303423488⟩, ⟨(-80869729459 : ℚ) / 72057594037927936, (323478917829 : ℚ) / 288230376151711744⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state126, box126⟩

end ABCFlow.Leg3Tangent.Q3
