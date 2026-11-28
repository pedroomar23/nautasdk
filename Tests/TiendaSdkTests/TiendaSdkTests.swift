import Foundation
@testable import TiendaSdk
import XCTest

final class TiendaSdkTests: XCTestCase {
    
    // MARK: - Datos
    
    func testDatos() async throws {
        
    }
    
    // MARK: - Banner
    
    func testBanner() async throws {
        let jsonString = """
            {
                "banner_top": [
                    {
                        "id": 2,
                        "nombre_boton": "COMPRAR PLANES",
                        "icono": "/static/tienda_etecsa/iconos/home/carrusel_top/PLANESPAQUETESBOLSAS_ICONOTOP_INACTIVO_TIENDAETECSA.svg",
                        "imagen": "/static/tienda_etecsa/imagenes/home/carrusel_top/SERVICIOS_EN_LINEA_BANNER2_ETECSA.jpg",
                        "icono_secundario": "/static/tienda_etecsa/iconos/home/carrusel_top/PLANESPAQUETESBOLSAS_ICONOTOP_ACTIVO_TIENDAETECSA.svg",
                        "imagen_celular": "/static/tienda_etecsa/imagenes/home/carrusel_top/SERVICIOS_EN_LINEA_420x420_BANNER2_ETECSA.jpg",
                        "url": "/usuarios/moviles/voz"
                    },
                    {
                        "id": 4,
                        "nombre_boton": "ACTIVAR SERVICIOS SUPLEMENTARIOS",
                        "icono": "/static/tienda_etecsa/iconos/home/carrusel_top/SERVICIOSSUPLEMENTARIO_ICONOTOP_INACTIVO_TIENDAETECSA.svg",
                        "imagen": "/static/tienda_etecsa/imagenes/home/carrusel_top/SERVICIOS_EN_LINEA_BANNER3_ETECSA.jpg",
                        "icono_secundario": "/static/tienda_etecsa/iconos/home/carrusel_top/SERVICIOSSUPLEMENTARIO_ICONOTOP_ACTIVO_TIENDAETECSA.svg",
                        "imagen_celular": "/static/tienda_etecsa/imagenes/home/carrusel_top/SERVICIOS_EN_LINEA_420x420_BANNER3_ETECSA.jpg",
                        "url": "/usuarios/hogar/linea-fija/suplementarios"
                    },
                    {
                        "id": 3,
                        "nombre_boton": "PAGAR FACTURA",
                        "icono": "/static/tienda_etecsa/iconos/home/carrusel_top/FACTURATELEFONICA_ICONOTOP_INACTIVO_TIENDAETECSA.svg",
                        "imagen": "/static/tienda_etecsa/imagenes/home/carrusel_top/SERVICIOS_EN_LINEA_BANNER1_ETECSA.jpg",
                        "icono_secundario": "/static/tienda_etecsa/iconos/home/carrusel_top/FACTURATELEFONICA_ICONOTOP_ACTIVO_TIENDAETECSA.svg",
                        "imagen_celular": "/static/tienda_etecsa/imagenes/home/carrusel_top/SERVICIOS_EN_LINEA_420x420_BANNER1_ETECSA.jpg",
                        "url": "/usuarios/hogar/linea-fija/pago-factura"
                    },
                    {
                        "id": 1,
                        "nombre_boton": "RECARGAR NAUTA HOGAR",
                        "icono": "/static/tienda_etecsa/iconos/home/carrusel_top/NAUTAHOGAR_ICONOTOP_INACTIVO_TIENDAETECSA.svg",
                        "imagen": "/static/tienda_etecsa/imagenes/home/carrusel_top/SERVICIOS_EN_LINEA_BANNER4_ETECSA.jpg",
                        "icono_secundario": "/static/tienda_etecsa/iconos/home/carrusel_top/NAUTAHOGAR_ICONOTOP_ACTIVO_TIENDAETECSA.svg",
                        "imagen_celular": "/static/tienda_etecsa/imagenes/home/carrusel_top/SERVICIOS_EN_LINEA_420x420_BANNER4_ETECSA.jpg",
                        "url": "/usuarios/hogar/nauta-hogar/pago-cuota"
                    }
                ],
                "ppb": [
                    {
                        "id": 1,
                        "nombre": "Plan de Datos 3GB",
                        "precio": 3360.0,
                        "tarifa_consumo": 0,
                        "package3G": 0,
                        "package4G": 0,
                        "descripcion": [
                            {
                                "id": 1,
                                "title": "Plan 3GB",
                                "description": "Plan 3GB"
                            }
                        ],
                        "imagen": "/static/tienda_etecsa/imagenes/servicios_moviles/bolsas_paquetes_planes/PAQUETES_COMPRA DIRECTA_3GB.svg"
                    },
                    {
                        "id": 2,
                        "nombre": "Plan de Datos 7GB",
                        "precio": 6720.0,
                        "tarifa_consumo": 0,
                        "package3G": 0,
                        "package4G": 0,
                        "descripcion": [
                            {
                                "id": 2,
                                "title": "Plan 7 GB",
                                "description": "Plan 7 GB"
                            }
                        ],
                        "imagen": "/static/tienda_etecsa/imagenes/servicios_moviles/bolsas_paquetes_planes/PAQUETES_COMPRA DIRECTA_7GB.svg"
                    },
                    {
                        "id": 3,
                        "nombre": "Plan de Datos 15GB",
                        "precio": 11760.0,
                        "tarifa_consumo": 0,
                        "package3G": 0,
                        "package4G": 0,
                        "descripcion": [
                            {
                                "id": 3,
                                "title": "Plan 15GB",
                                "description": "Plan 15GB"
                            }
                        ],
                        "imagen": "/static/tienda_etecsa/imagenes/servicios_moviles/bolsas_paquetes_planes/PAQUETES_COMPRA DIRECTA_15GB.svg"
                    }
                ],
                "banner_itermedio": {
                    "banner_image": "/static/tienda_etecsa/imagenes/home/banner_intermedio/IMAGENTIENDA-ETECSA.jpg",
                    "banner_phone_image": "/static/tienda_etecsa/imagenes/home/banner_intermedio/IMAGENTIENDA-DERECHA-ETECSA.jpg"
                },
                "oportunidades": [
                    {
                        "id": 1,
                        "title": "¡Navegue con más velocidad!",
                        "subtitle": "¿Ya puede acceder a la red 4G?",
                        "action_name": "HABILITAR",
                        "image": "/static/tienda_etecsa/imagenes/home/oportunidades/OPORTUNIDADES_ACTIVAR4G_ETECSA.jpg",
                        "url_name": "/usuarios/moviles/cambios-linea/habilitar-accesos"
                    },
                    {
                        "id": 2,
                        "title": "¡Proteja su saldo Móvil!",
                        "subtitle": "Cambie la clave para transferir saldo",
                        "action_name": "CAMBIAR",
                        "image": "/static/tienda_etecsa/imagenes/home/oportunidades/OPORTUNIDADES_RECARGAMOVIL2_ETECSA.jpg",
                        "url_name": "/usuarios/moviles/cambios-linea/cambiar-clave"
                    },
                    {
                        "id": 3,
                        "title": "¡Gane en comodidad!",
                        "subtitle": "Utilice los servicios suplementarios",
                        "action_name": "ACTIVAR",
                        "image": "/static/tienda_etecsa/imagenes/home/oportunidades/IMAGENSERVICIOPORTUNIDADES4_300x180_100KB_ETECSA.jpg",
                        "url_name": "/usuarios/hogar/linea-fija/suplementarios"
                    }
                ]
            }
        """
        let jsonData = try XCTUnwrap(jsonString.data(using: .utf8))
        let banner = try JSONDecoder().decode(Banner.self, from: jsonData)
        
        XCTAssertEqual(banner.bannerTop.count, 4)
        XCTAssertEqual(banner.bannerTop[0].id, 2)
        XCTAssertEqual(banner.bannerTop[0].nombreBoton, "COMPRAR PLANES")
        XCTAssertEqual(banner.bannerTop[0].url, "/usuarios/moviles/voz")
        
        XCTAssertEqual(banner.ppb.count, 3)
        XCTAssertEqual(banner.ppb[0].id, 1)
        XCTAssertEqual(banner.ppb[0].precio, 3360.0)
        XCTAssertEqual(banner.ppb[0].descripcion.count, 1)
        XCTAssertEqual(banner.ppb[0].descripcion[0].title, "Plan 3GB")
        
        XCTAssertEqual(banner.bannerIntermedio.bannerImage, "/static/tienda_etecsa/imagenes/home/banner_intermedio/IMAGENTIENDA-ETECSA.jpg")
        
        XCTAssertEqual(banner.oportunidades.count, 3)
        XCTAssertEqual(banner.oportunidades[0].actionName, "HABILITAR")
        XCTAssertEqual(banner.oportunidades[0].urlName, "/usuarios/moviles/cambios-linea/habilitar-accesos")
    }

    // MARK: - Carrito

    func testCarrito() throws {
        let jsonString = """
        {
            "id_carrito":2416,
            "ecrm":[],
            "totalECRM":0,
            "ema":[{
                "id":"015926",
                 "service":"+53 55627579",
                 "real_import":3360.0,
                 "description":"Compra de Plan de Datos 3GB",
                 "pay_type":2,
                 "refill":"P016",
                 "plan":1,
                "plan3":0
            }],
            "totalEMA":3360.0,
            "gesnauta":[],
             "totalGESNAUTA":0,
            "disponible":true
        }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let carrito = try JSONDecoder().decode(Carrito.self, from: jsonData)
        print("JSON RESPONSE: \(carrito)")
    }

    // MARK: - Pagos

    func testPagos() async throws {
        let jsonString = """
            {
                "id_transaccion":"20250716105055N2ou03",
                "id_pasarela":"b8e64e83e80a4aa2a81de382eb5b4514",
                "importe":"4.75",
                "moneda":"CUP",
                "fecha":"16/07/2025 10:50AM",
                "nombre":"Pedro Omar Casabella Lemus",
                "forma_pago":"ENZONA",
                "url":"https://www.enzona.net/checkout/018e698186406c499a9e6ea58b7d7a2840/login"
            }
        """
        let jsonData = try XCTUnwrap(jsonString.data(using: .utf8))
        let pagos = try JSONDecoder().decode(Pagos.self, from: jsonData)

        XCTAssertEqual(pagos.idTransaccion, "20250716105055N2ou03")
        XCTAssertEqual(pagos.idPasarela, "b8e64e83e80a4aa2a81de382eb5b4514")
        XCTAssertEqual(pagos.importe, "4.75")
        XCTAssertEqual(pagos.moneda, "CUP")
        XCTAssertEqual(pagos.fecha, "16/07/2025 10:50AM")
        XCTAssertEqual(pagos.nombre, "Pedro Omar Casabella Lemus")
        XCTAssertEqual(pagos.formaPago, "ENZONA")
        XCTAssertEqual(pagos.url, "https://www.enzona.net/checkout/018e698186406c499a9e6ea58b7d7a2840/login")
    }

    // MARK: - Ordenes

    func testOrdenes() async throws {
        let jsonString = """
            {
                "ordenes":[{
                    "id_orden":3557555,
                    "numero_orden":"20250716105055N2ou03",
                    "estado":2,
                    "fecha":"16/07/2025",
                    "hora":"10:59 AM",
                    "costo":5.0,
                    "pagos_ecrm":[],
                    "pagos_ema":[],
                    "pagos_gesnauta":[{
                        "id":397124,
                        "real_import":5.0,
                        "description":"Recarga de cuenta nauta",
                        "access_login":"pedroomar.casabella@nauta.com.cu",
                        "pay_status_gateway":2,
                        "pay_status_local":2
                    }]
                }
                ]
            }
        """
        let jsonData = try XCTUnwrap(jsonString.data(using: .utf8))
        let ordenes = try JSONDecoder().decode(Ordenes.self, from: jsonData)
        print("JSON RESPONSE: \(ordenes)")

        XCTAssertEqual(ordenes.ordenes.count, 1)

        let orden = try XCTUnwrap(ordenes.ordenes.first)
        XCTAssertEqual(orden.idOrden, 3557555)
        XCTAssertEqual(orden.numeroOrden, "20250716105055N2ou03")
        XCTAssertEqual(orden.estado, 2)
        XCTAssertEqual(orden.fecha, "16/07/2025")
        XCTAssertEqual(orden.hora, "10:59 AM")
        XCTAssertEqual(orden.costo, 5.0)
        XCTAssertTrue(orden.pagosEcrm.isEmpty)
        XCTAssertTrue(orden.pagosEma.isEmpty)
        XCTAssertEqual(orden.pagosGesnauta.count, 1)

        let pago = try XCTUnwrap(orden.pagosGesnauta.first)
        XCTAssertEqual(pago.id, 397124)
        XCTAssertEqual(pago.realImport, 5.0)
        XCTAssertEqual(pago.description, "Recarga de cuenta nauta")
        XCTAssertEqual(pago.accessLogin, "pedroomar.casabella@nauta.com.cu")
        XCTAssertEqual(pago.payStatusGateway, 2)
        XCTAssertEqual(pago.payStatusLocal, 2)
    }

    // MARK: - Perfil

    func testPerfil() async throws {
        let jsonString = """
            {
                "usuario": {
                    "id":2659,
                    "tipo_usuario":true,
                    "nombre":"Pedro Omar",
                    "primer_apellido":"Casabella",
                    "segundo_apellido":"Lemus",
                    "carnet":"98121602406",
                    "tipoci":1,
                    "provincia":1,
                    "municipio":7,
                    "sexo":1,
                    "direccion":"Km92 Carretera Cantral Reparto La Conchita",
                    "movil":"+53 55627579",
                    "email":"",
                    "post_pago":false
                },
                "beneficiarios":[],
                "servicios":{
                    "moviles":[{
                        "key":1,
                        "value":"+53 55627579"
                    }]
                    ,"fijos":[{
                        "key":1,
                        "value":"+53 48766053"
                    }],
                    "nauta":[{
                        "key":1,
                        "value":"pedroomar.casabella@nauta.com.cu"
                    }],
                    "nauta_hogar":[],
                    "nauta_correo":[]
                },
                "municipios":[{
                    "id":1,
                    "name":"Consolación del Sur",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":"13,Minipunto San Andres|50,Centro Multiservicios Consolacion|7,Minipunto Abel Santamaria"
                },{
                    "id":2,"name":"Guane",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":"33,Oficina Comercial Guane"
                },{
                    "id":3,
                    "name":"La Palma",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":"10,Oficina Comercial Pinar Del Rio|11,Centro Multiservicios Hermanos Cruz|12,Oficina Comercial La Palma|14,Oficina Comercial Minas De Matahambre|17,Minipunto Isabel Rubio|18,Centro Multiservicio Marti|23,Centro Multiservicios Vinales|29,Oficina Empresa Pinar Del Rio|4,Minipunto Coloma|58,Centro Multiservicios Balneario San Diego|59,Minipunto Herradura|6,Minipunto La Linea|8,Minipunto La Alameda|9,Centro Multiservicios Pinar Del Rio"
                },{
                    "id":4,
                    "name":"Los Palacios",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":"73,Oficina Comercial Los Palacios"
                },{
                    "id":5,
                    "name":"Mantua",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":
                    "36,Oficina Comercial Mantua"
                },{
                    "id":6,
                    "name":"Minas de Matahambre",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":"15,Minipunto Santa Lucia|56,Minipunto Sumidero"
                },{
                    "id":7,"name":"Pinar del Río",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":"10,Oficina Comercial Pinar Del Rio|11,Centro Multiservicios Hermanos Cruz|12,Oficina Comercial La Palma|14,Oficina Comercial Minas De Matahambre|17,Minipunto Isabel Rubio|18,Centro Multiservicio Marti|23,Centro Multiservicios Vinales|29,Oficina Empresa Pinar Del Rio|4,Minipunto Coloma|58,Centro Multiservicios Balneario San Diego|59,Minipunto Herradura|6,Minipunto La Linea|8,Minipunto La Alameda|9,Centro Multiservicios Pinar Del Rio"
                },{
                    "id":8,
                    "name":"San Juan y Martínez",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":"19,Oficina Comercial San Juan Y Martinez"
                },{
                    "id":9,
                    "name":"San Luis",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":"21,Oficina Comercial San Luis"
                },{
                    "id":10,
                    "name":"Sandino",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":"22,Minipunto Las Martinas|30,Centro Multiservicios Sandino|5,Minipunto Bolivar"
                },{
                    "id":11,
                    "name":"Viñales",
                    "provincia_id":1,
                    "municipalitie_dpa":"",
                    "store_code_name":"26,Minipunto Vinnales|31,Minipunto Puerto Esperanza"
                }]}
            """
        let jsonData = try XCTUnwrap(jsonString.data(using: .utf8))
        let perfil = try JSONDecoder().decode(Perfil.self, from: jsonData)
        print("JSON RESPONSE: \(perfil)")

        // usuario
        XCTAssertEqual(perfil.usuario.id, 2659)
        XCTAssertTrue(perfil.usuario.tipoUsuario)
        XCTAssertEqual(perfil.usuario.nombre, "Pedro Omar")
        XCTAssertEqual(perfil.usuario.primerApellido, "Casabella")
        XCTAssertEqual(perfil.usuario.segundoApellido, "Lemus")
        XCTAssertEqual(perfil.usuario.carnet, "98121602406")
        XCTAssertEqual(perfil.usuario.tipoci, 1)
        XCTAssertEqual(perfil.usuario.provincia, 1)
        XCTAssertEqual(perfil.usuario.municipio, 7)
        XCTAssertEqual(perfil.usuario.sexo, 1)
        XCTAssertEqual(perfil.usuario.direccion, "Km92 Carretera Cantral Reparto La Conchita")
        XCTAssertEqual(perfil.usuario.movil, "+53 55627579")
        XCTAssertEqual(perfil.usuario.email, "")
        XCTAssertFalse(perfil.usuario.postPago)

        // beneficiarios
        XCTAssertTrue(perfil.beneficiarios.isEmpty)

        // servicios
        XCTAssertEqual(perfil.servicios.moviles.count, 1)
        XCTAssertEqual(perfil.servicios.moviles.first?.key, 1)
        XCTAssertEqual(perfil.servicios.moviles.first?.value, "+53 55627579")
        XCTAssertEqual(perfil.servicios.fijos.count, 1)
        XCTAssertEqual(perfil.servicios.fijos.first?.value, "+53 48766053")
        XCTAssertEqual(perfil.servicios.nauta.count, 1)
        XCTAssertEqual(perfil.servicios.nauta.first?.value, "pedroomar.casabella@nauta.com.cu")
        XCTAssertTrue(perfil.servicios.nautaHogar.isEmpty)
        XCTAssertTrue(perfil.servicios.nautaCorreo.isEmpty)

        // municipios
        XCTAssertEqual(perfil.municipios.count, 11)
        let primero = try XCTUnwrap(perfil.municipios.first)
        XCTAssertEqual(primero.id, 1)
        XCTAssertEqual(primero.name, "Consolación del Sur")
        XCTAssertEqual(primero.provinciaId, 1)
        XCTAssertEqual(primero.municipalitieDpa, "")
        XCTAssertEqual(primero.storeCodeName, "13,Minipunto San Andres|50,Centro Multiservicios Consolacion|7,Minipunto Abel Santamaria")
        XCTAssertEqual(perfil.municipios[6].name, "Pinar del Río")
    }

    // MARK: - Provincias

    func testProvincias() async throws {
        let jsonString = """
            [
                {
                    "id":1,
                    "name":"Pinar del Río",
                    "state_dpa":"21"
                },{
                    "id":2,
                    "name":"Artemisa",
                    "state_dpa":"22"
                },{
                    "id":3,
                    "name":"Mayabeque",
                    "state_dpa":"24"
                },{
                    "id":4,
                    "name":"La Habana",
                    "state_dpa":"23"
                },{
                    "id":5,
                    "name":"Matanzas",
                    "state_dpa":"25"
                },{
                    "id":6,
                    "name":"Villa Clara",
                    "state_dpa":"26"
                },{
                    "id":7,
                    "name":"Cienfuegos",
                    "state_dpa":"27"
                },{
                    "id":8,
                    "name":"Sancti Spíritus",
                    "state_dpa":"28"
                },{
                    "id":9,
                    "name":"Ciego de Ávila",
                    "state_dpa":"29"
                },{
                    "id":10,
                    "name":"Camagüey",
                    "state_dpa":"30"
                },{
                    "id":11,
                    "name":"Las Tunas",
                    "state_dpa":"31"
                },{
                    "id":12,
                    "name":"Holguín",
                    "state_dpa":"32"
                },{
                    "id":13,
                    "name":"Granma",
                    "state_dpa":"33"
                },{
                    "id":14,
                    "name":"Santiago de Cuba",
                    "state_dpa":"34"
                },{
                    "id":15,
                    "name":"Guantánamo",
                    "state_dpa":"35"
                },{
                    "id":16,
                    "name":"Isla de la Juventud",
                    "state_dpa":"40"
                }
            ]
            """
        let jsonData = try XCTUnwrap(jsonString.data(using: .utf8))
        let provincias = try JSONDecoder().decode([Provincias].self, from: jsonData)
        print("JSON RESPONSE: \(provincias)")

        XCTAssertEqual(provincias.count, 16)

        let primera = try XCTUnwrap(provincias.first)
        XCTAssertEqual(primera.id, 1)
        XCTAssertEqual(primera.name, "Pinar del Río")
        XCTAssertEqual(primera.stateDpa, "21")

        XCTAssertEqual(provincias[3].name, "La Habana")
        XCTAssertEqual(provincias[3].stateDpa, "23")
        XCTAssertEqual(provincias[7].name, "Sancti Spíritus")
        XCTAssertEqual(provincias[8].name, "Ciego de Ávila")
        XCTAssertEqual(provincias[11].name, "Holguín")

        let ultima = try XCTUnwrap(provincias.last)
        XCTAssertEqual(ultima.id, 16)
        XCTAssertEqual(ultima.name, "Isla de la Juventud")
        XCTAssertEqual(ultima.stateDpa, "40")
    }

    // MARK: - ServiciosMoviles

    func testServiciosMoviles() async throws {
        let jsonString = """
            {
                "numero":"5355627579",
                "balance":"75.01 CUP",
                "pinCode":"1234",
                "tipolinea":"prepago",
                "tarifaC":"no",
                "facticacion":"29/08/2016",
                "fsupervicion":"24/05/2026",
                "fexpiracion":"20/11/2026",
                "planAmigo":"si",
                "numerosAmigos":"\\n.5354293471\\n.5354609692\\n.5354883634\\n",
                "voz":"12:21:38",
                "fvoz":"14/08/2025",
                "sms":"5514",
                "fsms":"14/08/2025",
                "bonoDatosNacionales":"294.58 MB",
                "fdatosnac":"14/08/2025",
                "datos":"0.39 GB",
                "fdatosinter":"14/08/2025",
                "montoPermitidoRecarga":"360.0 CUP ."
            }
            """
        let jsonData = try XCTUnwrap(jsonString.data(using: .utf8))
        let servicio = try JSONDecoder().decode(ServiciosMoviles.self, from: jsonData)
        print("JSON RESPONSE: \(servicio)")

        XCTAssertEqual(servicio.numero, "5355627579")
        XCTAssertEqual(servicio.balance, "75.01 CUP")
        XCTAssertEqual(servicio.pinCode, "1234")
        XCTAssertEqual(servicio.tipolinea, "prepago")
        XCTAssertEqual(servicio.tarifaC, "no")
        XCTAssertEqual(servicio.facticacion, "29/08/2016")
        XCTAssertEqual(servicio.fsupervicion, "24/05/2026")
        XCTAssertEqual(servicio.fexpiracion, "20/11/2026")
        XCTAssertEqual(servicio.planAmigo, "si")
        XCTAssertEqual(servicio.numerosAmigos, "\n.5354293471\n.5354609692\n.5354883634\n")
        XCTAssertEqual(servicio.voz, "12:21:38")
        XCTAssertEqual(servicio.fvoz, "14/08/2025")
        XCTAssertEqual(servicio.sms, "5514")
        XCTAssertEqual(servicio.fsms, "14/08/2025")
        XCTAssertEqual(servicio.bonoDatosNacionales, "294.58 MB")
        XCTAssertEqual(servicio.fdatosnac, "14/08/2025")
        XCTAssertEqual(servicio.datos, "0.39 GB")
        XCTAssertEqual(servicio.fdatosinter, "14/08/2025")
        XCTAssertEqual(servicio.montoPermitidoRecarga, "360.0 CUP .")
    }
}
