/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-8710724993 : ℚ) / 1152921504606846976, (8710722859 : ℚ) / 1152921504606846976⟩, ⟨(-1788024655 : ℚ) / 288230376151711744, (1788024653 : ℚ) / 288230376151711744⟩, ⟨(-6836694441 : ℚ) / 1152921504606846976, (3418347221 : ℚ) / 576460752303423488⟩], ![⟨(-203266418955 : ℚ) / 1152921504606846976, (12704151201 : ℚ) / 72057594037927936⟩, ⟨(-68426643463 : ℚ) / 1152921504606846976, (34213321729 : ℚ) / 576460752303423488⟩, ⟨(-64988706209 : ℚ) / 1152921504606846976, (64988706209 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state64, box64⟩

end ABCFlow.Leg3Tangent.Q2
