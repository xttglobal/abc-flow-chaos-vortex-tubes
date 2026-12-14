/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State182
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box182 : Fin 2 → JetChecker.Box := ![![⟨(-10053114684193 : ℚ) / 1152921504606846976, (5026557341559 : ℚ) / 576460752303423488⟩, ⟨(-1465171893995 : ℚ) / 576460752303423488, (1465171893985 : ℚ) / 576460752303423488⟩, ⟨(-1001496146123 : ℚ) / 576460752303423488, (1001496146135 : ℚ) / 576460752303423488⟩], ![⟨(-13935231358311 : ℚ) / 288230376151711744, (55740925433009 : ℚ) / 1152921504606846976⟩, ⟨(-7343984741673 : ℚ) / 576460752303423488, (14687969483341 : ℚ) / 1152921504606846976⟩, ⟨(-4933607594915 : ℚ) / 576460752303423488, (9867215189823 : ℚ) / 1152921504606846976⟩]]

def state182 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state182, box182⟩

end ABCFlow.Leg6Tangent.Q3
