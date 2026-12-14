/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-3989818069 : ℚ) / 1152921504606846976, (3989818055 : ℚ) / 1152921504606846976⟩, ⟨(-1152392513 : ℚ) / 576460752303423488, (1152392519 : ℚ) / 576460752303423488⟩, ⟨(-744759779 : ℚ) / 576460752303423488, (372379885 : ℚ) / 288230376151711744⟩], ![⟨(-78595196853 : ℚ) / 1152921504606846976, (78595196763 : ℚ) / 1152921504606846976⟩, ⟨(-18380926087 : ℚ) / 576460752303423488, (36761852173 : ℚ) / 1152921504606846976⟩, ⟨(-1486062615 : ℚ) / 72057594037927936, (185757827 : ℚ) / 9007199254740992⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state81, box81⟩

end ABCFlow.Leg6Tangent.Q1
