
.. _program_listing_file_include_sgpl_library_prefab_SansLocalRegulationOpLibrary.hpp:

Program Listing for File SansLocalRegulationOpLibrary.hpp
=========================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_library_prefab_SansLocalRegulationOpLibrary.hpp>` (``include/sgpl/library/prefab/SansLocalRegulationOpLibrary.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_LIBRARY_PREFAB_SANSLOCALREGULATIONOPLIBRARY_HPP_INCLUDE
   #define SGPL_LIBRARY_PREFAB_SANSLOCALREGULATIONOPLIBRARY_HPP_INCLUDE
   
   #include "../../operations/operations.hpp"
   
   #include "../OpLibrary.hpp"
   
   namespace sgpl {
   
   using SansLocalRegulationOpLibrary = sgpl::OpLibrary<
     sgpl::ForkIf,
     sgpl::Nop<>,
     sgpl::TerminateIf,
     sgpl::Add,
     sgpl::Divide,
     sgpl::Modulo,
     sgpl::Multiply,
     sgpl::Subtract,
     sgpl::Equal,
     sgpl::GreaterThan,
     sgpl::LessThan,
     sgpl::LogicalAnd,
     sgpl::LogicalOr,
     sgpl::NotEqual,
     sgpl::global::Anchor,
     sgpl::global::JumpIf,
     sgpl::global::JumpIfNot,
     sgpl::global::RegulatorAdj<>,
     sgpl::global::RegulatorGet<>,
     sgpl::global::RegulatorSet<>,
     sgpl::local::Anchor,
     sgpl::local::JumpIf,
     sgpl::local::JumpIfNot,
     sgpl::Decrement,
     sgpl::Increment,
     sgpl::Negate,
     sgpl::Not,
     sgpl::RandomBool,
     sgpl::RandomDraw,
     sgpl::Terminal
   >;
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_LIBRARY_PREFAB_SANSLOCALREGULATIONOPLIBRARY_HPP_INCLUDE
