
.. _program_listing_file_include_sgpl_debug_sgpl_error.hpp:

Program Listing for File sgpl_error.hpp
=======================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_debug_sgpl_error.hpp>` (``include/sgpl/debug/sgpl_error.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_DEBUG_SGPL_ERROR_HPP_INCLUDE
   #define SGPL_DEBUG_SGPL_ERROR_HPP_INCLUDE
   
   #include "sgpl_always_assert.hpp"
   
   #ifndef NDEBUG
   #define sgpl_error(...) sgpl_always_assert(0 && "unreachable", __VA_ARGS__)
   #else
   #define sgpl_error(...)
   #endif // #ifndef NDEBUG
   
   #endif // #ifndef SGPL_DEBUG_SGPL_ERROR_HPP_INCLUDE
