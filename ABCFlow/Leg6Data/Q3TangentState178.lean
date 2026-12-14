/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State178
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box178 : Fin 2 → JetChecker.Box := ![![⟨(-4451305395799 : ℚ) / 1152921504606846976, (1112826348739 : ℚ) / 288230376151711744⟩, ⟨(-2761040613297 : ℚ) / 1152921504606846976, (1380520306641 : ℚ) / 576460752303423488⟩, ⟨(-330980838707 : ℚ) / 144115188075855872, (2647846709689 : ℚ) / 1152921504606846976⟩], ![⟨(-13361777504175 : ℚ) / 576460752303423488, (13361777504081 : ℚ) / 576460752303423488⟩, ⟨(-13931943743291 : ℚ) / 1152921504606846976, (13931943743283 : ℚ) / 1152921504606846976⟩, ⟨(-6526408057867 : ℚ) / 576460752303423488, (13052816115727 : ℚ) / 1152921504606846976⟩]]

def state178 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state178, box178⟩

end ABCFlow.Leg6Tangent.Q3
