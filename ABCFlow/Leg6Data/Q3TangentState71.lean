/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-639511021 : ℚ) / 288230376151711744, (1279021951 : ℚ) / 576460752303423488⟩, ⟨(-36714327 : ℚ) / 72057594037927936, (587429233 : ℚ) / 1152921504606846976⟩, ⟨(-312591067 : ℚ) / 576460752303423488, (625182133 : ℚ) / 1152921504606846976⟩], ![⟨(-34870416885 : ℚ) / 576460752303423488, (17435208455 : ℚ) / 288230376151711744⟩, ⟨(-595142919 : ℚ) / 72057594037927936, (595142919 : ℚ) / 72057594037927936⟩, ⟨(-635550065 : ℚ) / 72057594037927936, (635550065 : ℚ) / 72057594037927936⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state71, box71⟩

end ABCFlow.Leg6Tangent.Q3
