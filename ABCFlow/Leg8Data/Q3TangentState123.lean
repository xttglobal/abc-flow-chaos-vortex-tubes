/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-4150554267877 : ℚ) / 1152921504606846976, (2075277134153 : ℚ) / 576460752303423488⟩, ⟨(-1072240540061 : ℚ) / 1152921504606846976, (1072240540021 : ℚ) / 1152921504606846976⟩, ⟨(-176868387299 : ℚ) / 576460752303423488, (353736774575 : ℚ) / 1152921504606846976⟩], ![⟨(-25209268903011 : ℚ) / 1152921504606846976, (1575579306463 : ℚ) / 72057594037927936⟩, ⟨(-3195116473949 : ℚ) / 576460752303423488, (6390232947935 : ℚ) / 1152921504606846976⟩, ⟨(-2075649489507 : ℚ) / 1152921504606846976, (518912372381 : ℚ) / 288230376151711744⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state123, box123⟩

end ABCFlow.Leg8Tangent.Q3
