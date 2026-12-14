/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-151863129177 : ℚ) / 1152921504606846976, (75931563811 : ℚ) / 576460752303423488⟩, ⟨(-60324441073 : ℚ) / 1152921504606846976, (3770277567 : ℚ) / 72057594037927936⟩, ⟨(-35886539459 : ℚ) / 576460752303423488, (560727179 : ℚ) / 9007199254740992⟩], ![⟨(-1313769294705 : ℚ) / 1152921504606846976, (656884647853 : ℚ) / 576460752303423488⟩, ⟨(-247051604383 : ℚ) / 576460752303423488, (247051604385 : ℚ) / 576460752303423488⟩, ⟨(-146775466337 : ℚ) / 288230376151711744, (293550932671 : ℚ) / 576460752303423488⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state84, box84⟩

end ABCFlow.Leg4Tangent.Q3
