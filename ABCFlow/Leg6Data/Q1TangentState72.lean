/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-1212026945 : ℚ) / 576460752303423488, (2424053865 : ℚ) / 1152921504606846976⟩, ⟨(-322631791 : ℚ) / 576460752303423488, (161315895 : ℚ) / 288230376151711744⟩, ⟨(-84242135 : ℚ) / 144115188075855872, (673937071 : ℚ) / 1152921504606846976⟩], ![⟨(-8111330055 : ℚ) / 144115188075855872, (16222660079 : ℚ) / 288230376151711744⟩, ⟨(-5194554617 : ℚ) / 576460752303423488, (5194554621 : ℚ) / 576460752303423488⟩, ⟨(-5442237161 : ℚ) / 576460752303423488, (10884474329 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state72, box72⟩

end ABCFlow.Leg6Tangent.Q1
