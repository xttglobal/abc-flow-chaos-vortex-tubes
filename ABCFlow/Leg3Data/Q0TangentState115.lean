/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-563636347323 : ℚ) / 1152921504606846976, (563636347091 : ℚ) / 1152921504606846976⟩, ⟨(-272899837749 : ℚ) / 576460752303423488, (34112479719 : ℚ) / 72057594037927936⟩, ⟨(-309146691559 : ℚ) / 1152921504606846976, (77286672897 : ℚ) / 288230376151711744⟩], ![⟨(-2197549622807 : ℚ) / 576460752303423488, (4395099246451 : ℚ) / 1152921504606846976⟩, ⟨(-4033979456231 : ℚ) / 1152921504606846976, (4033979456221 : ℚ) / 1152921504606846976⟩, ⟨(-559498047871 : ℚ) / 288230376151711744, (1118996095735 : ℚ) / 576460752303423488⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state115, box115⟩

end ABCFlow.Leg3Tangent.Q0
