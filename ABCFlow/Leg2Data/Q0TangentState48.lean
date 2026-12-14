/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-256345039 : ℚ) / 1152921504606846976, (128172457 : ℚ) / 576460752303423488⟩, ⟨(-26844719 : ℚ) / 576460752303423488, (3355589 : ℚ) / 72057594037927936⟩, ⟨(-22459519 : ℚ) / 576460752303423488, (44919039 : ℚ) / 1152921504606846976⟩], ![⟨(-25455705029 : ℚ) / 1152921504606846976, (25455705121 : ℚ) / 1152921504606846976⟩, ⟨(-1703886483 : ℚ) / 1152921504606846976, (1703886481 : ℚ) / 1152921504606846976⟩, ⟨(-233850047 : ℚ) / 288230376151711744, (467700093 : ℚ) / 576460752303423488⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state48, box48⟩

end ABCFlow.Leg2Tangent.Q0
