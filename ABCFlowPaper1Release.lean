/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ActualHorseshoeIntegration
import ActualEntryMargin
import ABCFlow.ActualLeg1ExitMargin
import ABCFlow.HistoricalCrossingSpeed
import ABCFlow.HistoricalHeightMargins
import ABCFlow.PhysicalClassicalEntropy
import ABCFlow.InducedSectionEquality
import ABCFlow.SectionReturnNeighborhood
import ABCFlow.EntropyPrintedIntervals
import ABCFlow.EuclideanTorusSeparation
import ABCFlow.CertifiedWindowSpeed
import ABCFlow.DistinctStreamlines
import ABCFlow.FullSectionEntropy
import ABCFlow.ClosedSuspension
import ABCFlow.PrimitiveStreamlines

/-! Complete theorem entrypoint for Theorem A of the paper, ABC-flow symbolic
chaos. Theorems B and C have a separate entrypoint, ABCFlowPaper41Release. The two
environments use identical shared field and flow artifacts, but different
historical interfaces named ABCFlow.CompactReturnData. No combined Lean
environment or conjunction theorem is claimed. -/
