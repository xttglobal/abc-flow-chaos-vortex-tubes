/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-164135696897 : ℚ) / 1152921504606846976, (164135696903 : ℚ) / 1152921504606846976⟩, ⟨(-61880369381 : ℚ) / 1152921504606846976, (30940184689 : ℚ) / 576460752303423488⟩, ⟨(-28122120731 : ℚ) / 576460752303423488, (28122120733 : ℚ) / 576460752303423488⟩], ![⟨(-725138088937 : ℚ) / 576460752303423488, (1450276177013 : ℚ) / 1152921504606846976⟩, ⟨(-520184658419 : ℚ) / 1152921504606846976, (130046164607 : ℚ) / 288230376151711744⟩, ⟨(-29517673559 : ℚ) / 72057594037927936, (472282776935 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state84, box84⟩

end ABCFlow.Leg2Tangent.Q3
