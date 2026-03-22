local widget = require("widget")

-- FONDO
display.setDefault("background", 0.02, 0.05, 0.1)

-- HEADER
local header = display.newRect(display.contentCenterX, 40, display.contentWidth, 80)
header:setFillColor(0, 0.2, 0.4)

-- TITULO
local title = display.newText({
    text = "Diagnosticos",
    x = display.contentCenterX,
    y = 40,
    font = native.systemFontBold,
    fontSize = 32
})

-- GRUPO DINAMICO
local displayGroup = display.newGroup()

-- TABLA DE BOTONES
local botones = {}

-- FUNCION LIMPIAR
local function limpiarPantalla()
    -- BORRAR CONTENIDO
    for i = displayGroup.numChildren, 1, -1 do
        displayGroup[i]:removeSelf()
    end

    -- MOSTRAR BOTONES OTRA VEZ
    for i = 1, #botones do
        botones[i].isVisible = true
    end
end

-- FUNCION MOSTRAR INFO
local function mostrarInfo(datos)
    limpiarPantalla()

    -- OCULTAR BOTONES
    for i = 1, #botones do
        botones[i].isVisible = false
    end

    -- CUADRO
    local bg = display.newRoundedRect(
        displayGroup,
        display.contentCenterX,
        display.contentCenterY,
        320,
        420,
        12
    )
    bg:setFillColor(0, 0.1, 0.2, 0.95)
    bg.strokeWidth = 3
    bg:setStrokeColor(0, 0.8, 1)

    -- TEXTO
    local txt = display.newText({
        parent = displayGroup,
        text = "SÍNTOMA: " .. datos.label:upper() ..
               "\n\nPOSIBLE CAUSA:\n" .. datos.causa ..
               "\n\nPROTOCOLO:\n" .. datos.recomendacion,
        x = display.contentCenterX,
        y = display.contentCenterY - 40,
        width = 280,
        font = native.systemFont,
        fontSize = 22,
        align = "center"
    })

    -- BOTON CERRAR
    local btnCerrar = widget.newButton({
        label = "Cerrar",
        x = display.contentCenterX,
        y = display.contentCenterY + 160,
        width = 180,
        height = 50,
        shape = "roundedRect",
        cornerRadius = 10,
        fillColor = { default={0.8, 0.2, 0.2}, over={1, 0.3, 0.3} },
        labelColor = { default={1,1,1} },
        onRelease = limpiarPantalla
    })
    displayGroup:insert(btnCerrar)

    -- ANIMACION
    displayGroup.alpha = 0
    transition.to(displayGroup, { time = 300, alpha = 1 })
end

-- DATOS
local eventos = {
    { 
        label = "Temblores incontrolables", 
        causa = "Hipotermia, temperatura del agua", 
        recomendacion = "Uso de mantas térmicas y líquidos calientes (no hirviendo) de forma gradual" 
    },
    { 
        label = "Convulsiones", 
        causa = "Toxicidad por oxígeno, presión del entorno", 
        recomendacion = "Cambiar gas o ascender lentamente. Mantener al buzo horizontal" 
    },
    { 
        label = "Jadeo extremo", 
        causa = "Falta de aire, presión del entorno", 
        recomendacion = "Reducir esfuerzo, respirar lento y usar mezclas con helio" 
    },
    { 
        label = "Dolor en articulaciones", 
        causa = "Enfermedad por descompresión", 
        recomendacion = "Ascenso controlado y uso de cámara hiperbárica" 
    }
}

-- CREAR BOTONES
for i, dato in ipairs(eventos) do
    local btn = widget.newButton({
        label = dato.label,
        x = display.contentCenterX,
        y = 140 + (i * 80),
        width = 300,
        height = 60,
        shape = "roundedRect",
        cornerRadius = 10,
        fontSize = 18,
        fillColor = { default={0, 0.4, 0.6}, over={0, 0.6, 0.9} },
        labelColor = { default={1,1,1} },
        onRelease = function()
            mostrarInfo(dato)
        end
    })

    botones[#botones + 1] = btn
end