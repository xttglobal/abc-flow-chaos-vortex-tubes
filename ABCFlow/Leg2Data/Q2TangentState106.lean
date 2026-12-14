/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-44703017147 : ℚ) / 144115188075855872, (178812069453 : ℚ) / 576460752303423488⟩, ⟨(-233773860303 : ℚ) / 1152921504606846976, (116886930143 : ℚ) / 576460752303423488⟩, ⟨(-129537531777 : ℚ) / 1152921504606846976, (16192191473 : ℚ) / 144115188075855872⟩], ![⟨(-750421303293 : ℚ) / 288230376151711744, (1500842606539 : ℚ) / 576460752303423488⟩, ⟨(-1693909675719 : ℚ) / 1152921504606846976, (105869354733 : ℚ) / 72057594037927936⟩, ⟨(-886745167773 : ℚ) / 1152921504606846976, (443372583887 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state106, box106⟩

end ABCFlow.Leg2Tangent.Q2
