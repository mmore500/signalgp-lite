
.. _program_listing_file_include_sgpl_introspection_count_nop_instructions.hpp:

Program Listing for File count_nop_instructions.hpp
===================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_introspection_count_nop_instructions.hpp>` (``include/sgpl/introspection/count_nop_instructions.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_INTROSPECTION_COUNT_NOP_INSTRUCTIONS_HPP_INCLUDE
   #define SGPL_INTROSPECTION_COUNT_NOP_INSTRUCTIONS_HPP_INCLUDE
   
   #include <cassert>
   
   #include "../program/Program.hpp"
   
   #include "count_instructions.hpp"
   
   namespace sgpl {
   
   template<typename Spec>
   size_t count_nop_instructions( const sgpl::Program<Spec>& program ) {
   
     assert(
       sgpl::count_instructions<Spec>( program, "op" )
       == program.size() - sgpl::count_instructions<Spec>( program, "nop" )
     );
   
     return sgpl::count_instructions<Spec>( program, "nop" );
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_INTROSPECTION_COUNT_NOP_INSTRUCTIONS_HPP_INCLUDE
