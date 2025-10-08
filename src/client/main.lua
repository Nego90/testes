local Phone = {}

Phone.events = {
    start = function (...)
        return Phone:start (...)
    end;

    render = function (...)
        return Phone:render (...)
    end;

    toggle = function (...)
        return Phone:toggle (...)
    end;

    click = function (...)
        return Phone:click (...)
    end;

    scroll = function (...)
        return Phone:scroll (...)
    end;

    update = function (...)
        return Phone:update (...)
    end;
}

function Phone:render ()
    moviment = animation.get ('animation.movement')
	interpolate = animation.get ('animation.alpha')

    self.buttons = false

    local x, y = moviment, self.pos.y

    dxDrawImageSpacing(x, y, respc(282), respc(570), 5, 'assets/images/background.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
    dxDrawImage(x + respc(10), y + respc(10), respc(261), respc(551), 'assets/images/wallpapers/'..self.walpaper..'.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))

    if self.window == 'index' then 
        dxDrawImageSpacing(x + respc(41), y + respc(488), respc(199), respc(40), 3, 'assets/images/bg-infos-down.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
        dxDrawText(formatHour(), x + respc(13), y + respc(67), respc(255), respc(72), tocolor(255, 255, 255, interpolate), 1.0, getFont('regular', respc(48 * 0.88)), 'center', 'top')
        dxDrawText(formatData(), x + respc(13), y + respc(143), respc(255), respc(17), tocolor(255, 255, 255, interpolate), 1.0, getFont('regular', respc(13 * 0.88)), 'center', 'top')

    elseif self.window == 'start' then 
        dxDrawRoundedRectangle(x + respc(25), y + respc(486), respc(232), respc(60), respc(18), tocolor(0, 0, 0, interpolate * 0.2))

        local alreadyDrawn = {}

        if self.apps and #self.apps ~= 0 then 
            for i, v in ipairs(self.apps) do 
                if self.index_app[v['1']] and not alreadyDrawn[v['1']] then 
                    dxDrawImageSpacing(x + respc(self.slots[self.index_app[v['1']]][1]), y + respc(self.slots[self.index_app[v['1']]][2]), respc(self.slots[self.index_app[v['1']]][3]), respc(self.slots[self.index_app[v['1']]][4]), 3, v['2'], 0, 0, 0, tocolor(255, 255, 255, interpolate))
                    dxDrawText(v['1'], x + respc(self.slots[self.index_app[v['1']]][1]), y + respc(self.slots[self.index_app[v['1']]][2] + 45), respc(40), respc(40), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(10 * 0.88)), 'center', 'top')
        
                    if isCursorInBox(x + respc(self.slots[self.index_app[v['1']]][1]), y + respc(self.slots[self.index_app[v['1']]][2]), respc(self.slots[self.index_app[v['1']]][3]), respc(self.slots[self.index_app[v['1']]][4])) then 
                        self.buttons = {type = 'click-app', data = v['1']}
                    end
                    
                    alreadyDrawn[v['1']] = true
                end
            end
        end

    elseif self.window == 'Contatos' and not self.openwindow then 
        dxDrawImage(x + respc(10), y + respc(10), respc(261), respc(551), 'assets/images/bg-openwindow.png', 0, 0, 0, tocolor(0, 0, 0, interpolate))

        dxDrawImageSpacing(x + respc(26), y + respc(69), respc(20), respc(20), 3, 'assets/images/ic-arrow.png', 0, 0, 0, tocolor(89, 154, 248, interpolate))
        dxDrawText('Voltar', x + respc(50), y + respc(69), respc(33), respc(14), tocolor(89, 154, 248, interpolate), 1.0, getFont('bold', respc(12 * 0.88)))

        dxDrawImageSpacing(x + respc(232), y + respc(67), respc(24), respc(24), 3, 'assets/images/ic-add.png', 0, 0, 0, tocolor(89, 154, 248, interpolate))

        dxDrawText('Contatos', x + respc(26), y + respc(106), respc(93), respc(26), tocolor(255, 255, 255, interpolate), 1.0, getFont('bold', respc(18 * 0.88)))

        dxDrawRoundedRectangle(x + respc(26), y + respc(147), respc(230), respc(30), respc(8), tocolor(34, 34, 34, interpolate))
        dxDrawImageSpacing(x + respc(32), y + respc(153), respc(18), respc(18), 3, 'assets/images/ic-search.png', 0, 0, 0, tocolor(138, 136, 137, interpolate))

        editbox.create('Pesquisar', 'editbox:search', x + respc(54), y + respc(147), respc(55), respc(30), 0, 0, 20, interpolate, getFont('bold', respc(12 * 0.88)), 'left', 'center', {138, 136, 137}, false)

        dxDrawRectangle(x + respc(26), y + respc(189), respc(230), respc(2), tocolor(57, 57, 59, interpolate * 0.5))

        dxDrawText('Emergências', x + respc(26), y + respc(202), respc(83), respc(17), tocolor(138, 136, 137, interpolate), 1.0, getFont('bold', respc(13 * 0.88)))
        
        local line = 0
        for i, v in ipairs(config.settings.emergencyContats) do 
            if (i > self.pag.emergencyContats and line < 3) then 
                line = line + 1

                dxDrawText(v.name, x + respc(26), y + respc(231 + 47 * line - 47), respc(35), respc(17), tocolor(255, 255, 255, linenterpolate), 1.0, getFont('medium', respc(12 * 0.88)))
                dxDrawText(v.number, x + respc(26), y + respc(252 + 47 * line - 47), respc(21), respc(14), tocolor(138, 136, 137, interpolate), 1.0, getFont('medium', respc(11 * 0.88)))

                dxDrawRoundedRectangle(x + respc(224), y + respc(232 + 46 * line - 46), respc(32), respc(32), respc(26), (isCursorInBox(x + respc(224), y + respc(232 + 46 * line - 46), respc(32), respc(32)) and tocolor(47, 47, 48, interpolate) or tocolor(27, 27, 28, interpolate)))
                dxDrawImageSpacing(x + respc(234), y + respc(242 + 46 * line - 46), respc(12), respc(12), 3, 'assets/images/ic-phone.png', 0, 0, 0, tocolor(29, 111, 242, interpolate))

                if isCursorInBox(x + respc(224), y + respc(232 + 46 * line - 46), respc(32), respc(32)) then 
                    self.buttons = {type = 'call', data = v}
                end
            end
        end

        dxDrawText('Contatos', x + respc(26), y + respc(374), respc(83), respc(17), tocolor(138, 136, 137, interpolate), 1.0, getFont('bold', respc(13 * 0.88)))

        if isCursorInBox(x + respc(23), y + respc(66), respc(61), respc(26)) then 
            self.buttons = {type = 'return'}
        elseif isCursorInBox(x + respc(232), y + respc(67), respc(24), respc(24)) then 
            self.buttons = {type = 'window-add-contact'}
        end

    elseif self.window == 'add-contact' and not self.openwindow then
        dxDrawImage(x + respc(10), y + respc(10), respc(261), respc(551), 'assets/images/bg-openwindow.png', 0, 0, 0, tocolor(0, 0, 0, interpolate))

        dxDrawImageSpacing(x + respc(26), y + respc(69), respc(20), respc(20), 3, 'assets/images/ic-arrow.png', 0, 0, 0, tocolor(89, 154, 248, interpolate))
        dxDrawText('Voltar', x + respc(50), y + respc(69), respc(33), respc(14), tocolor(89, 154, 248, interpolate), 1.0, getFont('bold', respc(12 * 0.88)))

        dxDrawText('Criar contato', x + respc(26), y + respc(106), respc(93), respc(26), tocolor(255, 255, 255, interpolate), 1.0, getFont('bold', respc(18 * 0.88)))

        dxDrawImageSpacing(x + respc(26), y + respc(142), respc(229), respc(88), 3, 'assets/images/bg-modal-contacts.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))

        editbox.create('Nome', 'editbox:name', x + respc(42), y + respc(142), respc(35), respc(38), 0, 0, 10, interpolate * 0.3, getFont('medium', respc(12 * 0.88)), 'left', 'center', {255, 255, 255}, false)
        editbox.create('Sobrenome', 'editbox:surname', x + respc(143), y + respc(142), respc(65), respc(38), 0, 0, 14, interpolate * 0.3, getFont('medium', respc(12 * 0.88)), 'left', 'center', {255, 255, 255}, false)

        editbox.create('Numero', 'editbox:number', x + respc(42), y + respc(192), respc(65), respc(38), 0, 0, 20, interpolate * 0.3, getFont('medium', respc(12 * 0.88)), 'left', 'center', {255, 255, 255}, true)

        dxDrawRoundedRectangle(x + respc(26), y + respc(242), respc(142), respc(38), respc(20), (isCursorInBox(x + respc(26), y + respc(242), respc(142), respc(38)) and button.exec('button.confirm.create', 500, 89, 154, 248, interpolate, interpolate) or button.exec('button.confirm.create', 500, 255, 255, 255, interpolate * 0.08, interpolate)))
        dxDrawText('Confirmar', x + respc(26), y + respc(242), respc(142), respc(38), (isCursorInBox(x + respc(26), y + respc(242), respc(142), respc(38)) and button.exec('text.confirm.create', 500, 255, 255, 255, interpolate, interpolate) or button.exec('text.confirm.create', 500, 255, 255, 255, interpolate * 0.25, interpolate)), 1.0, getFont('medium', respc(12 * 0.88)), 'center', 'center')

        if isCursorInBox(x + respc(23), y + respc(66), respc(61), respc(26)) then 
            self.buttons = {type = 'return'}
        end

    elseif self.window == 'Ajustes' and not self.openwindow then
        dxDrawImage(x + respc(10), y + respc(10), respc(261), respc(551), 'assets/images/bg-openwindow.png', 0, 0, 0, tocolor(0, 0, 0, interpolate))

        dxDrawText('Ajustes', x + respc(31), y + respc(88), respc(62), respc(21), tocolor(255, 255, 255, interpolate), 1.0, getFont('bold', respc(14 * 0.88)))

        dxDrawRoundedRectangle(x + respc(31), y + respc(129), respc(219), respc(38), respc(6), tocolor(255, 255, 255, interpolate * 0.06))

        dxDrawImageSpacing(x + respc(41), y + respc(136), respc(24), respc(24), 3, 'assets/images/apps/settings/wallpaper.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
        dxDrawText('Imagem de fundo', x + respc(73), y + respc(129), respc(91), respc(38), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)), 'left', 'center')
        dxDrawImageSpacing(x + respc(215), y + respc(139), respc(18), respc(18), 3, 'assets/images/ic-arrow.png', 180, 0, 0, (isCursorInBox(x + respc(215), y + respc(139), respc(18), respc(18)) and tocolor(89, 154, 248, interpolate) or tocolor(255, 255, 255, interpolate * 0.25)))

        dxDrawText('Audio', x + respc(31), y + respc(194), respc(62), respc(21), tocolor(255, 255, 255, interpolate), 1.0, getFont('bold', respc(14 * 0.88)))

        dxDrawRoundedRectangle(x + respc(31), y + respc(235), respc(219), respc(114), respc(6), tocolor(255, 255, 255, interpolate * 0.06))
        dxDrawRectangle(x + respc(31), y + respc(274), respc(219), respc(1), tocolor(255, 255, 255, interpolate * 0.07))
        dxDrawRectangle(x + respc(31), y + respc(311), respc(219), respc(1), tocolor(255, 255, 255, interpolate * 0.07))

        dxDrawImageSpacing(x + respc(41), y + respc(242), respc(24), respc(24), 3, 'assets/images/apps/settings/sound.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
        dxDrawImageSpacing(x + respc(41), y + respc(280), respc(24), respc(24), 3, 'assets/images/apps/settings/notification.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
        dxDrawImageSpacing(x + respc(41), y + respc(317), respc(24), respc(24), 3, 'assets/images/apps/settings/call.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))

        dxDrawText('Som de toque', x + respc(73), y + respc(235), respc(91), respc(38), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)), 'left', 'center')
        dxDrawText('Som notificação', x + respc(73), y + respc(274), respc(91), respc(38), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)), 'left', 'center')
        dxDrawText('Ligação estranhos', x + respc(73), y + respc(311), respc(91), respc(38), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)), 'left', 'center')

        dxDrawRoundedRectangle(x + respc(207), y + respc(245), respc(34), respc(18), respc(8), (self.audio.touch.active and button.exec('select.touch', 350, 52, 199, 89, interpolate, interpolate) or button.exec('select.touch', 350, 255, 255, 255, interpolate * 0.07, interpolate)))
        dxDrawRoundedRectangle(x + respc(207), y + respc(283), respc(34), respc(18), respc(8), (self.audio.notification.active and button.exec('select.notification', 350, 52, 199, 89, interpolate, interpolate) or button.exec('select.notification', 350, 255, 255, 255, interpolate * 0.07, interpolate)))
        dxDrawRoundedRectangle(x + respc(207), y + respc(320), respc(34), respc(18), respc(8), (self.audio.call.active and button.exec('select.call', 350, 52, 199, 89, interpolate, interpolate) or button.exec('select.call', 350, 255, 255, 255, interpolate * 0.07, interpolate)))

        local touch = interpolato(self.audio.touch.active and self.audio.touch.start or self.audio.touch.finish, self.audio.touch.active and self.audio.touch.finish or self.audio.touch.start, 0.08, 'touch')
        local notification = interpolato(self.audio.notification.active and self.audio.notification.start or self.audio.notification.finish, self.audio.notification.active and self.audio.notification.finish or self.audio.notification.start, 0.08, 'notification')
        local call = interpolato(self.audio.call.active and self.audio.call.start or self.audio.call.finish, self.audio.call.active and self.audio.call.finish or self.audio.call.start, 0.08, 'call')

        dxDrawRoundedRectangle(x + respc(touch), y + respc(247), respc(14), respc(14), respc(10), tocolor(255, 255, 255, interpolate))
        dxDrawRoundedRectangle(x + respc(notification), y + respc(285), respc(14), respc(14), respc(10), tocolor(255, 255, 255, interpolate))
        dxDrawRoundedRectangle(x + respc(call), y + respc(322), respc(14), respc(14), respc(10), tocolor(255, 255, 255, interpolate))

        dxDrawImageSpacing(x + respc(91), y + respc(543), respc(100), respc(4), 3, 'assets/images/bar.png', 0, 0, 0, (isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) and tocolor(255, 255, 255, interpolate * 0.5) or tocolor(255, 255, 255, interpolate)))
        
        if isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) then 
            self.buttons = {type = 'bar'};
        elseif isCursorInBox(x + respc(215), y + respc(139), respc(18), respc(18)) then 
            self.buttons = {type = 'window-change-wallpaper'}
        elseif isCursorInBox(x + respc(207), y + respc(245), respc(34), respc(18)) then 
            self.buttons = {type = 'change-sound'}
        elseif isCursorInBox(x + respc(207), y + respc(283), respc(34), respc(18)) then 
            self.buttons = {type = 'change-notification'}
        elseif isCursorInBox(x + respc(207), y + respc(320), respc(34), respc(18)) then 
            self.buttons = {type = 'change-call'}
        end

    elseif self.window == 'change-wallpaper' and not self.openwindow then 
        dxDrawImage(x + respc(10), y + respc(10), respc(261), respc(551), 'assets/images/bg-openwindow.png', 0, 0, 0, tocolor(0, 0, 0, interpolate))

        dxDrawImageSpacing(x + respc(26), y + respc(69), respc(20), respc(20), 3, 'assets/images/ic-arrow.png', 0, 0, 0, tocolor(89, 154, 248, interpolate))
        dxDrawText('Voltar', x + respc(50), y + respc(69), respc(33), respc(14), tocolor(89, 154, 248, interpolate), 1.0, getFont('bold', respc(12 * 0.88)))

        dxDrawText('PAPEIS DE PAREDE', x + respc(13), y + respc(112), respc(255), respc(17), tocolor(255, 255, 255, interpolate * 0.25), 1.0, getFont('medium', respc(12 * 0.88)), 'center', 'top')

        dxDrawImageSpacing(x + respc(77), y + respc(148), respc(127), respc(273), 3, 'assets/images/wallpapers/'..self.wallpaperIndex..'.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))

        dxDrawImageSpacing(x + respc(33), y + respc(273), respc(24), respc(24), 3, 'assets/images/ic-arrow.png', 0, 0, 0, (isCursorInBox(x + respc(33), y + respc(273), respc(24), respc(24)) and tocolor(89, 154, 248, interpolate) or tocolor(255, 255, 255, interpolate * 0.25)))
        dxDrawImageSpacing(x + respc(223), y + respc(273), respc(24), respc(24), 3, 'assets/images/ic-arrow.png', 180, 0, 0, (isCursorInBox(x + respc(223), y + respc(273), respc(24), respc(24)) and tocolor(89, 154, 248, interpolate) or tocolor(255, 255, 255, interpolate * 0.25)))

        dxDrawImageSpacing(x + respc(42), y + respc(450), respc(198), respc(36), 3, 'assets/images/button-change-wallpaper.png', 0, 0, 0, (isCursorInBox(x + respc(42), y + respc(450), respc(198), respc(36)) and button.exec('button.change-wallpaper', 500, 89, 154, 248, interpolate, interpolate) or button.exec('button.change-wallpaper', 500, 255, 255, 255, interpolate * 0.2, interpolate)))
        dxDrawText('Selecionar papel de parede', x + respc(42), y + respc(450), respc(198), respc(36), (isCursorInBox(x + respc(42), y + respc(450), respc(198), respc(36)) and button.exec('text.change-wallpaper', 500, 89, 154, 248, interpolate, interpolate) or button.exec('text.change-wallpaper', 500, 255, 255, 255, interpolate * 0.25, interpolate)), 1.0, getFont('medium', respc(12 * 0.88)), 'center', 'center')

        if isCursorInBox(x + respc(23), y + respc(66), respc(61), respc(26)) then 
            self.buttons = {type = 'return'}
        elseif isCursorInBox(x + respc(33), y + respc(273), respc(24), respc(24)) then
            self.buttons = {type = 'change-index-wallpaper-'}
        elseif isCursorInBox(x + respc(223), y + respc(273), respc(24), respc(24)) then
            self.buttons = {type = 'change-index-wallpaper+'}
        elseif isCursorInBox(x + respc(42), y + respc(450), respc(198), respc(36)) then 
            self.buttons = {type = 'change-wallpaper'}
        end

    elseif self.window == 'Banco' and not self.openwindow then 
        dxDrawImage(x + respc(10), y + respc(10), respc(261), respc(551), 'assets/images/bg-openwindow.png', 0, 0, 0, tocolor(0, 0, 0, interpolate))

        dxDrawText('Olá', x + respc(29), y + respc(66), respc(21), respc(17), tocolor(255, 255, 255, interpolate * 0.25), 1.0, getFont('medium', respc(12 * 0.88)))
        dxDrawText(_getPlayerName(localPlayer), x + respc(29), y + respc(87), respc(47), respc(17), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(13 * 0.88)))

        dxDrawText('NuBank', x + respc(204), y + respc(79), respc(49), respc(17), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(13 * 0.88)), 'right', 'top')

        dxDrawImageSpacing(x + respc(29), y + respc(117), respc(224), respc(251), 3, 'assets/images/apps/bank/background.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))

        dxDrawText('R$', x + respc(49), y + respc(117), respc(75), respc(38), tocolor(255, 255, 255, interpolate * 0.25), 1.0, getFont('medium', respc(12 * 0.88)), 'left', 'center')
        dxDrawText(convertNumber(getPlayerMoney(localPlayer)), x + respc(70), y + respc(117), respc(75), respc(38), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)), 'left', 'center')

        dxDrawText(_getPlayerName(localPlayer)..' #838383#'..(getElementData(localPlayer, 'ID') or 'N/A')..'', x + respc(41), y + respc(185), respc(56), respc(14), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)), 'left', 'top', false, false, false, true, false)
        dxDrawText('4223 0129 1232 3222', x + respc(41), y + respc(216), respc(56), respc(14), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)))
        dxDrawText('07/24', x + respc(41), y + respc(247), respc(56), respc(14), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)))
        
        editbox.create('Passaporte', 'editbox:id', x + respc(49), y + respc(287), respc(65), respc(38), 0, 0, 15, interpolate * 0.25, getFont('regular', respc(12 * 0.88)), 'left', 'center', {255, 255, 255}, true)
        editbox.create('Quantidade', 'editbox:quantity', x + respc(29), y + respc(330), respc(224), respc(38), 0, 0, 20, interpolate * 0.25, getFont('regular', respc(12 * 0.88)), 'center', 'center', {255, 255, 255}, true)

        dxDrawRoundedRectangle(x + respc(29), y + respc(377), respc(224), respc(38), respc(6), (isCursorInBox(x + respc(29), y + respc(377), respc(224), respc(38)) and button.exec('confirm.send.money', 750, 124, 22, 186, interpolate, interpolate) or button.exec('confirm.send.money', 750, 255, 255, 255, interpolate * 0.05, interpolate)))
        dxDrawText('Enviar dinheiro', x + respc(29), y + respc(377), respc(224), respc(38), (isCursorInBox(x + respc(29), y + respc(377), respc(224), respc(38)) and button.exec('text.send.money', 750, 255, 255, 255, interpolate, interpolate) or button.exec('text.send.money', 750, 255, 255, 255, interpolate * 0.25, interpolate)), 1.0, getFont('medium', respc(12 * 0.88)), 'center', 'center')
        
        local line = 0
        for i, v in ipairs (self.logs) do 
            if (i > self.pag.logs and line < 2) then 
                line = line + 1

                if not v then 
                    break
                end

                dxDrawText('Você', x + respc(29), y + respc(425 + 55 * line - 55), respc(31), respc(17), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)))

                if v.type == 'send' then 
                    dxDrawText('#4F4F4FEnviou #CE6767R$ '..convertNumber(v.amount)..' #4F4F4Fpara\n'..v.receiver..'', x + respc(29), y + respc(443 + 55 * line - 55), respc(137), respc(28), tocolor(255, 255, 255, interpolate), 1.0, getFont('regular', respc(12 * 0.88)), 'left', 'top', false, false, false, true, false)
                    dxDrawImageSpacing(x + respc(223), y + respc(432 + 55 * line - 55), respc(30), respc(30), 3, 'assets/images/apps/bank/bg-send.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
                else
                    dxDrawText('#4F4F4FRecebeu #5FAA74R$ '..convertNumber(v.amount)..' #4F4F4Fde\n'..v.receiver..'', x + respc(29), y + respc(443 + 55 * line - 55), respc(137), respc(28), tocolor(255, 255, 255, interpolate), 1.0, getFont('regular', respc(12 * 0.88)), 'left', 'top', false, false, false, true, false)
                    dxDrawImageSpacing(x + respc(223), y + respc(432 + 55 * line - 55), respc(30), respc(30), 3, 'assets/images/apps/bank/bg-received.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
                end
            end
        end

        dxDrawImageSpacing(x + respc(91), y + respc(543), respc(100), respc(4), 3, 'assets/images/bar.png', 0, 0, 0, (isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) and tocolor(255, 255, 255, interpolate * 0.5) or tocolor(255, 255, 255, interpolate)))
        
        if isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) then 
            self.buttons = {type = 'bar'};
        elseif isCursorInBox(x + respc(29), y + respc(377), respc(224), respc(38)) then
            self.buttons = {type = 'send-money'}
        end

    elseif self.window == 'App Store' and not self.openwindow then 
        dxDrawImage(x + respc(10), y + respc(10), respc(261), respc(551), 'assets/images/bg-openwindow.png', 0, 0, 0, tocolor(0, 0, 0, interpolate))
        
        dxDrawText('App Store', x + respc(26), y + respc(70), respc(100), respc(26), tocolor(255, 255, 255, interpolate), 1.0, getFont('bold', respc(18 * 0.88)))
        dxDrawRectangle(x + respc(26), y + respc(114), respc(230), respc(2), tocolor(57, 57, 59, interpolate * 0.5))

        dxDrawText('Novidade', x + respc(26), y + respc(133), respc(100), respc(26), tocolor(255, 255, 255, interpolate), 1.0, getFont('bold', respc(16 * 0.88)))
        dxDrawImageSpacing(x + respc(26), y + respc(172), respc(40), respc(40), 3, config.settings.news.app, 0, 0, 0, tocolor(255, 255, 255, interpolate))
        dxDrawText(config.settings.news.title, x + respc(78), y + respc(175), respc(56), respc(17), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)))
        dxDrawText(config.settings.news.description, x + respc(78), y + respc(196), respc(56), respc(17), tocolor(138, 136, 137, interpolate), 1.0, getFont('medium', respc(10 * 0.88)))

        dxDrawRectangle(x + respc(26), y + respc(230), respc(230), respc(2), tocolor(57, 57, 59, interpolate * 0.5))

        dxDrawText('Aplicativos', x + respc(26), y + respc(249), respc(100), respc(26), tocolor(255, 255, 255, interpolate), 1.0, getFont('bold', respc(16 * 0.88)))

        local line = 0 

        for i, v in ipairs(config.settings.apps) do 
            if (v.download) then 
                if (i > self.pag.app_store and line < 5) then
                    line = line + 1

                    dxDrawImageSpacing(x + respc(26), y + respc(281 + 46 * line - 46), respc(36), respc(36), 3, v[2], 0, 0, 0, tocolor(255, 255, 255, interpolate))
                    dxDrawText(v[1], x + respc(70), y + respc(281 + 46 * line - 46), respc(39), respc(17), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)))
                    dxDrawText(v[3], x + respc(70), y + respc(302 + 46 * line - 46), respc(39), respc(17), tocolor(138, 136, 137, interpolate), 1.0, getFont('medium', respc(10 * 0.88)))

                    if self.downloading == v[1] then 
                        rotation = (rotation + 2) % 360
                        dxDrawImageSpacing(x + respc(212), y + respc(286 + 46 * line - 46), respc(24), respc(24), 3, 'assets/images/loading.png', rotation, 0, 0, tocolor(255, 255, 255, interpolate))
                    else
                        dxDrawRoundedRectangle(x + respc(192), y + respc(286 + 46 * line - 46), respc(64), respc(24), respc(12), (isCursorInBox(x + respc(192), y + respc(286 + 46 * line - 46), respc(64), respc(24)) and tocolor(46, 46, 46, interpolate) or tocolor(27, 27, 28, interpolate)))
                        dxDrawText('OBTER', x + respc(192), y + respc(286 + 46 * line - 46), respc(64), respc(24), tocolor(29, 111, 242, interpolate), 1.0, getFont('bold', respc(10 * 0.88)), 'center', 'center')
                    end 

                    if isCursorInBox(x + respc(192), y + respc(286 + 46 * line - 46), respc(64), respc(24)) then 
                        self.buttons = {type = 'download-app', data = v[1], index_app = i}
                    end
                end
            end
        end

        dxDrawImageSpacing(x + respc(91), y + respc(543), respc(100), respc(4), 3, 'assets/images/bar.png', 0, 0, 0, (isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) and tocolor(255, 255, 255, interpolate * 0.5) or tocolor(255, 255, 255, interpolate)))
        
        if isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) then 
            self.buttons = {type = 'bar'};
        end

    elseif self.window == 'Maps' and not self.openwindow then 
        dxDrawImage(x + respc(10), y + respc(10), respc(261), respc(551), 'assets/images/bg-openwindow.png', 0, 0, 0, tocolor(0, 0, 0, interpolate))
        
        dxDrawText('Enviar localização', x + respc(29), y + respc(76), respc(163), respc(24), tocolor(255, 255, 255, interpolate), 1.0, getFont('bold', respc(18 * 0.88)))
        dxDrawImageSpacing(x + respc(29), y + respc(117), respc(224), respc(251), 3, 'assets/images/apps/maps/background.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))

        dxDrawText(self.zoneName and self.zoneName or 'Não encontrado', x + respc(49), y + respc(117), respc(160), respc(38), tocolor(255, 255, 255, interpolate * 0.25), 1.0, getFont('medium', respc(12 * 0.88)), 'left', 'center', true, false, false, false, false)
        
        editbox.create('Passaporte', 'editbox:send-location', x + respc(49), y + respc(330), respc(70), respc(38), 0, 0, 15, interpolate * 0.25, getFont('regular', respc(12 * 0.88)), 'left', 'center', {255, 255, 255}, true)

        dxDrawRoundedRectangle(x + respc(29), y + respc(377), respc(224), respc(38), respc(6), (isCursorInBox(x + respc(29), y + respc(377), respc(224), respc(38)) and button.exec('button.send.location', 500, 193, 65, 65, interpolate, interpolate) or button.exec('button.send.location', 500, 255, 255, 255, interpolate * 0.04, interpolate)))
        dxDrawText('Enviar localização', x + respc(29), y + respc(377), respc(224), respc(38), (isCursorInBox(x + respc(29), y + respc(377), respc(224), respc(38)) and button.exec('text.send.location', 500, 255, 255, 255, interpolate, interpolate) or button.exec('text.send.location', 500, 255, 255, 255, interpolate * 0.25, interpolate)), 1.0, getFont('medium', respc(12 * 0.88)), 'center', 'center')

        dxDrawImageSpacing(x + respc(91), y + respc(543), respc(100), respc(4), 3, 'assets/images/bar.png', 0, 0, 0, (isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) and tocolor(255, 255, 255, interpolate * 0.5) or tocolor(255, 255, 255, interpolate)))
        
        if isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) then 
            self.buttons = {type = 'bar'};
        elseif isCursorInBox(x + respc(29), y + respc(377), respc(224), respc(38)) then 
            self.buttons = {type = 'send-location'}
        end

    elseif self.window == 'Clima' and not self.openwindow then 
        dxDrawImageSpacing(x + respc(10), y + respc(10), respc(261), respc(551), 3, 'assets/images/apps/climate/background.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
        dxDrawText('Olá', x + respc(29), y + respc(66), respc(21), respc(16), tocolor(255, 255, 255, interpolate * 0.25), 1.0, getFont('medium', respc(12 * 0.88)))
        dxDrawText(_getPlayerName(localPlayer), x + respc(29), y + respc(86), respc(21), respc(16), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(13 * 0.88)))

        dxDrawText('Clima Tempo', x + respc(174), y + respc(78), respc(79), respc(16), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(12 * 0.88)), 'right', 'top')
        dxDrawImageSpacing(x + respc(125), y + respc(116), respc(32), respc(32), 3, 'assets/images/apps/climate/day.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
        
        local hour, minute = getTime ()

        if hour > 4 and hour < 19 then 
            dxDrawText('Dia', x + respc(10), y + respc(174), respc(261), respc(24), tocolor(255, 255, 255, interpolate), 1.0, getFont('semibold', respc(16 * 0.88)), 'center', 'top')
        else
            dxDrawText('Noite', x + respc(10), y + respc(174), respc(261), respc(24), tocolor(255, 255, 255, interpolate), 1.0, getFont('semibold', respc(16 * 0.88)), 'center', 'top')
        end

        dxDrawImageSpacing(x + respc(125), y + respc(234), respc(32), respc(32), 3, 'assets/images/apps/climate/info.png', 0, 0, 0, tocolor(123, 157, 235, interpolate))

        dxDrawText('Informação', x + respc(10), y + respc(275), respc(261), respc(17), tocolor(0, 0, 0, interpolate * 0.25), 1.0, getFont('medium', respc(13 * 0.88)), 'center', 'top')
        dxDrawText('Selecione o clima\nabaixo', x + respc(56), y + respc(295), respc(170), respc(42), tocolor(0, 0, 0, interpolate), 1.0, getFont('medium', respc(14 * 0.88)), 'center', 'top')

        dxDrawText('Clima', x + respc(64), y + respc(388), respc(35), respc(17), tocolor(0, 0, 0, interpolate * 0.25), 1.0, getFont('medium', respc(13 * 0.88)))
        dxDrawText('Dia', x + respc(65), y + respc(408), respc(35), respc(17), tocolor(0, 0, 0, interpolate), 1.0, getFont('medium', respc(14 * 0.88)), 'center', 'top')

        dxDrawText('Clima', x + respc(181 - 4), y + respc(388), respc(35), respc(17), tocolor(0, 0, 0, interpolate * 0.25), 1.0, getFont('medium', respc(13 * 0.88)))
        dxDrawText('Noite', x + respc(183 - 2), y + respc(408), respc(35), respc(17), tocolor(0, 0, 0, interpolate), 1.0, getFont('medium', respc(14 * 0.88)), 'center', 'top')

        dxDrawRoundedRectangle(x + respc(58), y + respc(442), respc(54), respc(54), respc(50), (isCursorInBox(x + respc(55), y + respc(442), respc(54), respc(54)) and button.exec('change.day', 500, 0, 0, 0, interpolate * 0.10, interpolate) or button.exec('change.day', 500, 0, 0, 0, interpolate * 0.06, interpolate)))
        dxDrawImageSpacing(x + respc(71), y + respc(455), respc(28), respc(28), 3, 'assets/images/apps/climate/day.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))

        dxDrawRoundedRectangle(x + respc(172), y + respc(442), respc(54), respc(54), respc(50), (isCursorInBox(x + respc(172), y + respc(442), respc(54), respc(54)) and button.exec('change.night', 500, 0, 0, 0, interpolate * 0.10, interpolate) or button.exec('change.night', 500, 0, 0, 0, interpolate * 0.06, interpolate)))
        dxDrawImageSpacing(x + respc(185), y + respc(455), respc(28), respc(28), 3, 'assets/images/apps/climate/night.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
        
        dxDrawImageSpacing(x + respc(91), y + respc(543), respc(100), respc(4), 3, 'assets/images/bar.png', 0, 0, 0, (isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) and tocolor(0, 0, 0, interpolate * 0.4) or tocolor(0, 0, 0, interpolate)))
    
        if isCursorInBox(x + respc(58), y + respc(442), respc(54), respc(54)) then 
            self.buttons = {type = 'change-climate', data = 'day'}
        elseif isCursorInBox(x + respc(172), y + respc(442), respc(54), respc(54)) then
            self.buttons = {type = 'change-climate', data = 'night'}
        elseif isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) then 
            self.buttons = {type = 'bar'};
        end

    elseif self.window == 'Discador' and not self.openwindow then 
        dxDrawImage(x + respc(10), y + respc(10), respc(261), respc(551), 'assets/images/bg-openwindow.png', 0, 0, 0, tocolor(0, 0, 0, interpolate))

        dxDrawText(self.digited, x + respc(56), y + respc(103), respc(169), respc(26), tocolor(255, 255, 255, interpolate), 1.0, getFont('bold', respc(20 * 0.88)), 'center', 'top')

        local count, row = 0, 0
        for i, v in ipairs(self.numbers) do 
            count = count + 1

            dxDrawRoundedRectangle(x + respc(50 + 66 * count - 66), y + respc(157 + 58 * row), respc(50), respc(50), respc(50), (isCursorInBox(x + respc(50 + 66 * count - 66), y + respc(157 + 58 * row), respc(50), respc(50)) and button.exec('key'..i, 500, 65, 65, 65, interpolate, interpolate) or button.exec('key'..i, 500, 51, 51, 51, interpolate, interpolate)))
            dxDrawText(v, x + respc(50 + 66 * count - 66), y + respc(157 + 58 * row), respc(50), respc(50), tocolor(255, 255, 255, interpolate), 1.0, getFont('bold', respc(18 * 0.88)), 'center', 'center')

            if isCursorInBox(x + respc(50 + 66 * count - 66), y + respc(157 + 58 * row), respc(50), respc(50)) then 
                self.buttons = {type = 'digit', data = v}
            end

            if (count >= 3) then 
                count = 0
                row = row + 1
            end
        end

        dxDrawRoundedRectangle(x + respc(116), y + respc(389), respc(50), respc(50), respc(50), (isCursorInBox(x + respc(116), y + respc(389), respc(50), respc(50)) and button.exec('button.call', 500, 106, 231, 106, interpolate, interpolate) or button.exec('button.call', 500, 103, 206, 103, interpolate, interpolate)))
        dxDrawImageSpacing(x + respc(131), y + respc(404), respc(20), respc(20), 3, 'assets/images/apps/discador/call.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
    
        if self.digited and self.digited ~= '' then
            dxDrawImageSpacing(x + respc(193), y + respc(401), respc(26), respc(26), 3, 'assets/images/apps/discador/erase.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
            
            if isCursorInBox(x + respc(193), y + respc(401), respc(26), respc(26)) then 
                self.buttons = {type = 'erase'}
            end
        end

        dxDrawImageSpacing(x + respc(91), y + respc(543), respc(100), respc(4), 3, 'assets/images/bar.png', 0, 0, 0, (isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) and tocolor(255, 255, 255, interpolate * 0.5) or tocolor(255, 255, 255, interpolate)))
    
        if isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) then 
            self.buttons = {type = 'bar'};
        end

    elseif self.window == 'Camera' and not self.openwindow then
        dxDrawImageSpacing(x + respc(10), y + respc(9), respc(261), respc(553), 3, 'assets/images/apps/camera/background.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))

        dxDrawText('FOTO', x + respc(128), y + respc(438), respc(31), respc(14), tocolor(248, 213, 81, interpolate), 1.0, getFont('bold', respc(10 * 0.88)), 'center', 'top')
        dxDrawImageSpacing(x + respc(118), y + respc(463), respc(50), respc(50), 3, 'assets/images/apps/camera/button.png', 0, 0, 0, (isCursorInBox(x + respc(113), y + respc(463), respc(50), respc(50)) and button.exec('button.foto', 500, 255, 255, 255, interpolate * 0.8, interpolate) or button.exec('button.foto', 500, 255, 255, 255, interpolate, interpolate)))

        dxDrawImageSpacing(x + respc(91), y + respc(543), respc(100), respc(4), 3, 'assets/images/bar.png', 0, 0, 0, (isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) and tocolor(255, 255, 255, interpolate * 0.5) or tocolor(255, 255, 255, interpolate)))
    
        if isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) then 
            self.buttons = {type = 'bar'};
        end
    end

    if self.openwindow then 
        local widht = interpolato (15, 261, 0.08, 'widht')
        local height = interpolato (15, 551, 0.08, 'height')
        
        dxDrawImage(x + respc(10), y + respc(10), respc(widht), respc(height), 'assets/images/bg-openwindow.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
        
        dxDrawImageSpacing(x + respc(13) + respc(widht / 2) - respc(40 / 2), y + respc(13) + respc(height / 2) - respc(40 / 2), respc(40), respc(40), 3, self.apps[self.windowIndex] and self.apps[self.windowIndex]['2'], 0, 0, 0, tocolor(255, 255, 255, interpolate))
    end

    if self.window ~= 'Camera' then 
        dxDrawImageSpacing(x + respc(101), y + respc(28), respc(151), respc(24), 3, 'assets/images/bg-infos.png', 0, 0, 0, tocolor(255, 255, 255, interpolate))
    end

    if self.window ~= 'index' and self.window ~= 'Camera' then 
        dxDrawText(formatHour(), x + respc(43), y + respc(28), respc(41), respc(24), tocolor(255, 255, 255, interpolate), 1.0, getFont('medium', respc(13 * 0.88)), 'left', 'center')
    elseif self.window ~= 'start' then 
        dxDrawImageSpacing(x + respc(91), y + respc(543), respc(100), respc(4), 3, 'assets/images/bar.png', 0, 0, 0, (isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) and tocolor(255, 255, 255, interpolate * 0.5) or tocolor(255, 255, 255, interpolate)))
        
        if isCursorInBox(x + respc(91), y + respc(543), respc(100), respc(4)) then 
            self.buttons = {type = 'bar'};
        end
    end
end

function Phone:toggle (method, dados)
    if method == 'show' then 
        if not (self.state) then 
            if (animation.isRunning ('animation.movement')) then
                return false;
            end
    
            if not dados then 
                return false;
            end

            self.state = true
            self.window = 'index'

            animation.exec ('animation.movement', self.pos.x + respc(330), self.pos.x, 100, 'OutQuad')
            animation.exec ('animation.alpha', 0, 255, 100, 'Linear')

            self.walpaper = dados.wallpaper

            self.audio = {
                touch = {active = dados.audio_settings.touch == 'true' and true or false, start = 209, finish = 225};
                notification = {active = dados.audio_settings.notification == 'true' and true or false, start = 209, finish = 225};
                call = {active = dados.audio_settings.call == 'true' and true or false, start = 209, finish = 225};
            };

            self.logs = dados.logs
            self.apps = dados.apps
      
            self.index_app = {}

            for i, v in ipairs(self.apps) do
                if v['1'] then 
                    if not (self.index_app[v['1']]) then
                        self.index_app[v['1']] = i
                    end
                end
            end

            local x, y, z = getElementPosition(localPlayer)
            self.zoneName = getZoneName(x, y, z)

            self.digited = ''

            editbox.events.start ()

            addEventHandler('onClientRender', root, Phone.events.render)
            addEventHandler('onClientClick', root, Phone.events.click)
        end
    elseif method == 'hide' then
        if (self.state) then 
            if (animation.isRunning ('animation.movement')) then
                return false;
            end

            self.state = false

            animation.exec ('animation.movement', self.pos.x, self.pos.x + respc(330), 100, 'OutQuad')
            animation.exec ('animation.alpha', 255, 0, 100, 'Linear')

            editbox.utils.destroyAllEdits ()

            setTimer(function()
                removeEventHandler('onClientRender', root, Phone.events.render)
                removeEventHandler('onClientClick', root, Phone.events.click)

                deleteAllTextures ()
            end, 490, 1)
        end
    end
end

function Phone:update (dados)
    if not dados or not type(dados) == 'table' then 
        return false;
    end 

    self.logs = dados.logs
    self.apps = dados.apps
          
    for i, v in ipairs(self.apps) do
        if not (self.index_app[v['1']]) then
            self.index_app[v['1']] = i
        end
    end
end

function Phone:click (button, state)
    if not (self.state) then
        return false;
    end

    if not self.buttons then 
        return false;
    end

    if (button == 'left' and state == 'down') then
        if self.buttons.type == 'bar' then 
            if self.window == 'index' then 
                self.window = 'start'
            else
                self.window = 'start'
            end

            self.digited = ''
            
        elseif self.buttons.type == 'click-app' then 
            self.window = self.buttons.data
            self.windowIndex = self.index_app[self.buttons.data]
            self.openwindow = true 

            setTimer(function ()
                self.openwindow = false
                interpolates['widht'] = 0
                interpolates['height'] = 0
            end, 1000, 1)

        elseif self.buttons.type == 'return' then 
            if self.window ~= 'start' or self.window ~= 'index' then 
                if self.window == 'add-contact' then
                    self.window = 'Contatos'
                elseif self.window == 'change-wallpaper' then 
                    self.window = 'Ajustes'
                else
                    self.window = 'start'
                end
            end

        elseif self.buttons.type == 'window-add-contact' then
            editbox.utils.destroyEdit ('editbox:search')
            self.window = 'add-contact'

        elseif self.buttons.type == 'call' then 
            triggerServerEvent(resourceName..':Server.send-call', resourceRoot, self.buttons.data.name)

        elseif self.buttons.type == 'change-sound' then 
            if self.audio.touch.active then 
                self.audio.touch.active = false
            else
                self.audio.touch.active = true
            end

            triggerServerEvent(resourceName..':Server.action', resourceRoot, 'change-audio-sound', self.audio.touch.active)

        elseif self.buttons.type == 'change-notification' then
            if self.audio.notification.active then 
                self.audio.notification.active = false
            else
                self.audio.notification.active = true
            end

            triggerServerEvent(resourceName..':Server.action', resourceRoot, 'change-audio-notification', self.audio.notification.active)

        elseif self.buttons.type == 'change-call' then
            if self.audio.call.active then 
                self.audio.call.active = false
            else
                self.audio.call.active = true
            end
            
            triggerServerEvent(resourceName..':Server.action', resourceRoot, 'change-audio-call', self.audio.call.active)

        elseif self.buttons.type == 'window-change-wallpaper' then 
            self.window = 'change-wallpaper'
            self.wallpaperIndex = 1

        elseif self.buttons.type == 'change-index-wallpaper-' then 
            if self.wallpaperIndex > 1 then 
                self.wallpaperIndex = self.wallpaperIndex - 1
            end

        elseif self.buttons.type == 'change-index-wallpaper+' then 
            if self.wallpaperIndex < #config.settings.wallpapers then 
                self.wallpaperIndex = self.wallpaperIndex + 1
            end

        elseif self.buttons.type == 'change-wallpaper' then
            if self.wallpaperIndex ~= 0 then 
                self.walpaper = self.wallpaperIndex
                triggerServerEvent(resourceName..':Server.action', resourceRoot, 'change-wallpaper', self.wallpaperIndex)
            end

        elseif self.buttons.type == 'send-money' then 
            local contents = {
                id = editbox.utils.getValue ('editbox:id');
                quantity = editbox.utils.getValue ('editbox:quantity')
            }

            if (contents.id and contents.id ~= '' and contents.id ~= 'Passaporte' and contents.quantity and contents.quantity ~= '' and contents.quantity ~= 'Quantidade') then
                triggerServerEvent(resourceName..':Server.pix', resourceRoot, contents.id, contents.quantity)
            else
                sendMessage('client', localPlayer, 'É necessário preencher todos os campos.', 'error')
            end

        elseif self.buttons.type == 'download-app' then 
            if self.downloading then 
                return false
            end

            self.downloading = self.buttons.data
            rotation = 0

            setTimer (function (index)
                triggerServerEvent(resourceName..':Server.download-app', resourceRoot, index)
                self.downloading = false
            end, 4 * 1000, 1, self.buttons.index_app)

        elseif self.buttons.type == 'send-location' then 
            local content = editbox.utils.getValue('editbox:send-location')

            if content and content ~= '' and content ~= 'Passaporte' then 
                triggerServerEvent(resourceName..':Server.send-location', resourceRoot, content)
            end

        elseif self.buttons.type == 'change-climate' then 
            if self.buttons.data == 'day' then 
                setTime (12, 0)
                sendMessage('client', localPlayer, 'Clima alterado para dia com sucesso.', 'success')

            elseif self.buttons.data == 'night' then
                setTime (22, 0)
                sendMessage('client', localPlayer, 'Clima alterado para noite com sucesso.', 'success')

            end

        elseif self.buttons.type == 'digit' then 
            if #self.digited > 12 then 
                return false;
            end

            self.digited = self.digited .. self.buttons.data

        elseif self.buttons.type == 'erase' then 
            if self.digited ~= '' then 
                self.digited = self.digited:sub(1, -2)
            end

        end
    end
end

function Phone:scroll (button, press)
    if not self.state then 
        return false;
    end

    if not press then 
        return false;
    end

    if self.window == 'Contatos' then 
        if isCursorInBox(self.pos.x + respc(26), self.pos.y + respc(202), respc(230), respc(152)) then 
            if (button == 'mouse_wheel_up' and self.pag.emergencyContats > 0) then
                self.pag.emergencyContats = self.pag.emergencyContats - 1
    
            elseif (button == 'mouse_wheel_down' and (#config.settings.emergencyContats - 3 > 0)) then 
                self.pag.emergencyContats = self.pag.emergencyContats + 1
    
                if self.pag.emergencyContats > #config.settings.emergencyContats - 3 then 
                    self.pag.emergencyContats = #config.settings.emergencyContats - 3
                end
            end
        end

    elseif self.window == 'Banco' then 
        if isCursorInBox(self.pos.x + respc(13), self.pos.y + respc(415), respc(255), respc(143)) then 
            if (button == 'mouse_wheel_up' and self.pag.logs > 0) then
                self.pag.logs = self.pag.logs - 1
    
            elseif (button == 'mouse_wheel_down' and (#self.logs - 2 > 0)) then 
                self.pag.logs = self.pag.logs + 1
    
                if self.pag.logs > #self.logs - 2 then 
                    self.pag.logs = #self.logs - 2
                end
            end
        end

    elseif self.window == 'App Store' then 
        if isCursorInBox(self.pos.x + respc(7), self.pos.y + respc(230), respc(268), respc(334)) then 
            if (button == 'mouse_wheel_up' and self.pag.app_store > 0) then
                self.pag.app_store = self.pag.app_store - 1
    
            elseif (button == 'mouse_wheel_down' and (#config.settings.apps - 5 > 0)) then 
                self.pag.app_store = self.pag.app_store + 1
    
                if self.pag.app_store > #config.settings.apps - 5 then 
                    self.pag.app_store = #config.settings.apps - 5
                end
            end
        end

    end
end

function Phone:start ()
    resourceName = getResourceName(getThisResource())

    animation.new ('animation.movement', 0, 0, 500, 'OutQuad')
	animation.new ('animation.alpha', 0, 0, 500, 'Linear', true)

    self.pos = Vector(screen.x - respc(330), screen.y / 2 - respc(570 / 2))

    self.state = false

    self.slots = getSlots ()
    self.index_app = {}

    self.pag = {
        emergencyContats = 0;
        logs = 0;
        app_store = 0;
    };

    self.numbers = {'1', '2', '3', '4', '5', '6', '7', '8', '9', '*', '0', '#'};
end

bindKey('mouse_wheel_up', 'down', Phone.events.scroll)
bindKey('mouse_wheel_down', 'down', Phone.events.scroll)

addEventHandler('onClientResourceStart', resourceRoot, Phone.events.start)

registerEvent(resourceName..':Client.toggle', resourceRoot, Phone.events.toggle)
registerEvent(resourceName..':Client.update', resourceRoot, Phone.events.update)