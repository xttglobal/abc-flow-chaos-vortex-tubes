/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State131
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box131 : Fin 2 → JetChecker.Box := ![![⟨(-234883915103 : ℚ) / 576460752303423488, (29360489567 : ℚ) / 72057594037927936⟩, ⟨(-27941927441 : ℚ) / 288230376151711744, (111767709953 : ℚ) / 1152921504606846976⟩, ⟨(-35894926307 : ℚ) / 576460752303423488, (71789852617 : ℚ) / 1152921504606846976⟩], ![⟨(-3516399912107 : ℚ) / 576460752303423488, (1758199955343 : ℚ) / 288230376151711744⟩, ⟨(-227131318683 : ℚ) / 288230376151711744, (908525274609 : ℚ) / 1152921504606846976⟩, ⟨(-112997145867 : ℚ) / 288230376151711744, (56498572933 : ℚ) / 144115188075855872⟩]]

def state131 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state131, box131⟩

end ABCFlow.Leg6Tangent.Q1
