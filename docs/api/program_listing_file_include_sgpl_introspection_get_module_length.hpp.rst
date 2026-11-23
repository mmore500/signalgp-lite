
.. _program_listing_file_include_sgpl_introspection_get_module_length.hpp:

Program Listing for File get_module_length.hpp
==============================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_introspection_get_module_length.hpp>` (``include/sgpl/introspection/get_module_length.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_INTROSPECTION_GET_MODULE_LENGTH_HPP_INCLUDE
   #define SGPL_INTROSPECTION_GET_MODULE_LENGTH_HPP_INCLUDE
   
   #include <cassert>
   
   #include "../program/GlobalAnchorIterator.hpp"
   #include "../program/Program.hpp"
   
   #include "get_module_pos.hpp"
   
   namespace sgpl {
   
   template<typename Spec>
   size_t get_module_length(
     const sgpl::Program<Spec>& program,
     const size_t module_idx
   ) {
   
     assert( sgpl::count_modules( program ) );
   
     if ( module_idx + 1 == sgpl::count_modules( program ) ) {
       // if last module, get distance to last inst instead of to next module
       return program.size() - sgpl::get_module_pos<Spec>( program, module_idx );
     } else return (
       sgpl::get_module_pos<Spec>( program, module_idx + 1 )
       - sgpl::get_module_pos<Spec>( program, module_idx )
     );
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_INTROSPECTION_GET_MODULE_LENGTH_HPP_INCLUDE
