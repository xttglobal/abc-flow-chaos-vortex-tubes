/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-2019429 : ℚ) / 576460752303423488, (2019429 : ℚ) / 576460752303423488⟩, ⟨(-1373945 : ℚ) / 576460752303423488, (1373939 : ℚ) / 576460752303423488⟩, ⟨(-85135 : ℚ) / 144115188075855872, (85135 : ℚ) / 144115188075855872⟩], ![⟨(-935439977 : ℚ) / 1152921504606846976, (233859999 : ℚ) / 288230376151711744⟩, ⟨(-150817877 : ℚ) / 288230376151711744, (603271525 : ℚ) / 1152921504606846976⟩, ⟨(-14112839 : ℚ) / 144115188075855872, (112902711 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state30, box30⟩

end ABCFlow.Leg3Tangent.Q0
