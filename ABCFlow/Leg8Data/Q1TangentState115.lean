/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-207245829843 : ℚ) / 288230376151711744, (414491659723 : ℚ) / 576460752303423488⟩, ⟨(-802353114617 : ℚ) / 1152921504606846976, (401176557311 : ℚ) / 576460752303423488⟩, ⟨(-458419530315 : ℚ) / 1152921504606846976, (229209765163 : ℚ) / 576460752303423488⟩], ![⟨(-5210136237671 : ℚ) / 1152921504606846976, (5210136238193 : ℚ) / 1152921504606846976⟩, ⟨(-4795226089273 : ℚ) / 1152921504606846976, (4795226089275 : ℚ) / 1152921504606846976⟩, ⟨(-1342402456911 : ℚ) / 576460752303423488, (1342402456923 : ℚ) / 576460752303423488⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state115, box115⟩

end ABCFlow.Leg8Tangent.Q1
