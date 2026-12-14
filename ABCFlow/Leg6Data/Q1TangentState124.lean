/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-793121954595 : ℚ) / 1152921504606846976, (198280490009 : ℚ) / 288230376151711744⟩, ⟨(-20536966747 : ℚ) / 576460752303423488, (2567120851 : ℚ) / 72057594037927936⟩, ⟨(-14595037121 : ℚ) / 576460752303423488, (29190074243 : ℚ) / 1152921504606846976⟩], ![⟨(-12555917606403 : ℚ) / 1152921504606846976, (12555917601031 : ℚ) / 1152921504606846976⟩, ⟨(-49673265547 : ℚ) / 144115188075855872, (397386124295 : ℚ) / 1152921504606846976⟩, ⟨(-23687303291 : ℚ) / 144115188075855872, (189498426327 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state124, box124⟩

end ABCFlow.Leg6Tangent.Q1
