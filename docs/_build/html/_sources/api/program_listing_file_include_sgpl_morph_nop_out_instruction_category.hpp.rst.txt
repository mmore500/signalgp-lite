
.. _program_listing_file_include_sgpl_morph_nop_out_instruction_category.hpp:

Program Listing for File nop_out_instruction_category.hpp
=========================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_morph_nop_out_instruction_category.hpp>` (``include/sgpl/morph/nop_out_instruction_category.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_MORPH_NOP_OUT_INSTRUCTION_CATEGORY_HPP_INCLUDE
   #define SGPL_MORPH_NOP_OUT_INSTRUCTION_CATEGORY_HPP_INCLUDE
   
   #include <string>
   
   #include "../program/Program.hpp"
   
   namespace sgpl {
   
   template<typename Spec>
   sgpl::Program<Spec> nop_out_instruction_category(
     sgpl::Program<Spec> program, const std::string& category
   ) {
   
     for ( auto& inst : program ) {
       if ( inst.GetCategories().count( category ) ) inst.NopOut();
     }
   
     return program;
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_MORPH_NOP_OUT_INSTRUCTION_CATEGORY_HPP_INCLUDE
