
.. _program_listing_file_include_sgpl_introspection_count_instructions.hpp:

Program Listing for File count_instructions.hpp
===============================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_introspection_count_instructions.hpp>` (``include/sgpl/introspection/count_instructions.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_INTROSPECTION_COUNT_INSTRUCTIONS_HPP_INCLUDE
   #define SGPL_INTROSPECTION_COUNT_INSTRUCTIONS_HPP_INCLUDE
   
   #include <algorithm>
   #include <string>
   
   #include "../program/GlobalAnchorIterator.hpp"
   #include "../program/Program.hpp"
   
   namespace sgpl {
   
   template<typename Spec>
   size_t count_instructions(
     const sgpl::Program<Spec>& program, const std::string& category
   ) {
   
     return std::count_if(
       std::begin( program ), std::end( program ),
       [&]( const auto& inst ){ return inst.GetCategories().count( category ); }
     );
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_INTROSPECTION_COUNT_INSTRUCTIONS_HPP_INCLUDE
