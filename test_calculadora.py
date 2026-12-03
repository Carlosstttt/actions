import pytest
from calculadora import sumar, restar, multiplicar, dividir

def test_sumar():
    assert sumar(2, 3) == 5

def test_restar():
    assert restar(5, 3) == 2

def test_multiplicar():
    assert multiplicar(2, 3) == 6

def test_dividir():
    assert dividir(6, 3) == 2