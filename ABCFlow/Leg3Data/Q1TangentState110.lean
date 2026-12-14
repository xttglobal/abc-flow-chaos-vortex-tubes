/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-16969214873 : ℚ) / 72057594037927936, (271507438809 : ℚ) / 1152921504606846976⟩, ⟨(-270163912445 : ℚ) / 1152921504606846976, (1055327783 : ℚ) / 4503599627370496⟩, ⟨(-242120934429 : ℚ) / 1152921504606846976, (242120934441 : ℚ) / 1152921504606846976⟩], ![⟨(-1169660775385 : ℚ) / 576460752303423488, (2339321551641 : ℚ) / 1152921504606846976⟩, ⟨(-513494619993 : ℚ) / 288230376151711744, (1026989239983 : ℚ) / 576460752303423488⟩, ⟨(-1758000206291 : ℚ) / 1152921504606846976, (1758000206295 : ℚ) / 1152921504606846976⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state110, box110⟩

end ABCFlow.Leg3Tangent.Q1
