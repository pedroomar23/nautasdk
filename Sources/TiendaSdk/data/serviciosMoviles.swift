//
//  serviciosMoviles.swift
//
//  Copyright (c) 2026 Pedro Omar
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy
//  of this software and associated documentation files (the "Software"), to deal
//  in the Software without restriction, including without limitation the rights
//  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//  copies of the Software, and to permit persons to whom the Software is
//  furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in
//  all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
//  THE SOFTWARE.
//

import Foundation

public struct ServiciosMoviles: Codable, Sendable {
    public let numero: String
    public let balance: String
    public let pinCode: String
    public let tipolinea: String
    public let tarifaC: String
    public let facticacion: String
    public let fsupervicion: String
    public let fexpiracion: String
    public let planAmigo: String
    public let numerosAmigos: String
    public let voz: String
    public let fvoz: String
    public let sms: String
    public let fsms: String
    public let bonoDatosNacionales: String
    public let fdatosnac: String
    public let datos: String
    public let fdatosinter: String
    public let montoPermitidoRecarga: String

    enum CodingKeys: String, CodingKey {
        case numero = "numero"
        case balance = "balance"
        case pinCode = "pinCode"
        case tipolinea = "tipolinea"
        case tarifaC = "tarifaC"
        case facticacion = "facticacion"
        case fsupervicion = "fsupervicion"
        case fexpiracion = "fexpiracion"
        case planAmigo = "planAmigo"
        case numerosAmigos = "numerosAmigos"
        case voz = "voz"
        case fvoz = "fvoz"
        case sms = "sms"
        case fsms = "fsms"
        case bonoDatosNacionales = "bonoDatosNacionales"
        case fdatosnac = "fdatosnac"
        case datos = "datos"
        case fdatosinter = "fdatosinter"
        case montoPermitidoRecarga = "montoPermitidoRecarga"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.numero = try container.decode(String.self, forKey: .numero)
        self.balance = try container.decode(String.self, forKey: .balance)
        self.pinCode = try container.decode(String.self, forKey: .pinCode)
        self.tipolinea = try container.decode(String.self, forKey: .tipolinea)
        self.tarifaC = try container.decode(String.self, forKey: .tarifaC)
        self.facticacion = try container.decode(String.self, forKey: .facticacion)
        self.fsupervicion = try container.decode(String.self, forKey: .fsupervicion)
        self.fexpiracion = try container.decode(String.self, forKey: .fexpiracion)
        self.planAmigo = try container.decode(String.self, forKey: .planAmigo)
        self.numerosAmigos = try container.decode(String.self, forKey: .numerosAmigos)
        self.voz = try container.decode(String.self, forKey: .voz)
        self.fvoz = try container.decode(String.self, forKey: .fvoz)
        self.sms = try container.decode(String.self, forKey: .sms)
        self.fsms = try container.decode(String.self, forKey: .fsms)
        self.bonoDatosNacionales = try container.decode(String.self, forKey: .bonoDatosNacionales)
        self.fdatosnac = try container.decode(String.self, forKey: .fdatosnac)
        self.datos = try container.decode(String.self, forKey: .datos)
        self.fdatosinter = try container.decode(String.self, forKey: .fdatosinter)
        self.montoPermitidoRecarga = try container.decode(String.self, forKey: .montoPermitidoRecarga)
    }

    public init(numero: String, balance: String, pinCode: String, tipolinea: String, tarifaC: String, facticacion: String, fsupervicion: String, fexpiracion: String, planAmigo: String, numerosAmigos: String, voz: String, fvoz: String, sms: String, fsms: String, bonoDatosNacionales: String, fdatosnac: String, datos: String, fdatosinter: String, montoPermitidoRecarga: String) {
        self.numero = numero
        self.balance = balance
        self.pinCode = pinCode
        self.tipolinea = tipolinea
        self.tarifaC = tarifaC
        self.facticacion = facticacion
        self.fsupervicion = fsupervicion
        self.fexpiracion = fexpiracion
        self.planAmigo = planAmigo
        self.numerosAmigos = numerosAmigos
        self.voz = voz
        self.fvoz = fvoz
        self.sms = sms
        self.fsms = fsms
        self.bonoDatosNacionales = bonoDatosNacionales
        self.fdatosnac = fdatosnac
        self.datos = datos
        self.fdatosinter = fdatosinter
        self.montoPermitidoRecarga = montoPermitidoRecarga
    }
}

