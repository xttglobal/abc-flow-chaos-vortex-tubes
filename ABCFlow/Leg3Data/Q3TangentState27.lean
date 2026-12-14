/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-137277 : ℚ) / 72057594037927936, (1098217 : ℚ) / 576460752303423488⟩, ⟨(-1658937 : ℚ) / 1152921504606846976, (829473 : ℚ) / 576460752303423488⟩, ⟨(-86281 : ℚ) / 288230376151711744, (86281 : ℚ) / 288230376151711744⟩], ![⟨(-272957803 : ℚ) / 576460752303423488, (545915601 : ℚ) / 1152921504606846976⟩, ⟨(-405929725 : ℚ) / 1152921504606846976, (202964851 : ℚ) / 576460752303423488⟩, ⟨(-70792931 : ℚ) / 1152921504606846976, (35396465 : ℚ) / 576460752303423488⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state27, box27⟩

end ABCFlow.Leg3Tangent.Q3
