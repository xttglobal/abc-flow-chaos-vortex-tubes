/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-13363806417 : ℚ) / 1152921504606846976, (13363806843 : ℚ) / 1152921504606846976⟩, ⟨(-12749765305 : ℚ) / 1152921504606846976, (199215083 : ℚ) / 18014398509481984⟩, ⟨(-2810826073 : ℚ) / 288230376151711744, (11243304291 : ℚ) / 1152921504606846976⟩], ![⟨(-216278708961 : ℚ) / 1152921504606846976, (54069677407 : ℚ) / 288230376151711744⟩, ⟨(-96661182233 : ℚ) / 1152921504606846976, (48330591119 : ℚ) / 576460752303423488⟩, ⟨(-84816131985 : ℚ) / 1152921504606846976, (21204032997 : ℚ) / 288230376151711744⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state65, box65⟩

end ABCFlow.Leg8Tangent.Q3
