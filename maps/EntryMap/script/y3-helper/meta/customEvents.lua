---@class ECAHelper
---@field call fun(name: '玩家加载项_import', 玩家id: integer, 加载项id: integer)
---@field call fun(name: '游戏加载项_import', 加载项id: integer)
---@field call fun(name: '伤害统计显示同步_import', 玩家id: integer, 同步id: integer)
---@field call fun(name: '武将面板刷新_import', 玩家id: integer, 武将: Unit, 类型id: integer)
---@field call fun(name: '[悬浮信息]列传信息同步_import', 玩家id: integer, 列传名: string, 待对齐控件: any, 显隐: boolean)
---@field call fun(name: '中控台刷新_import', 玩家id: integer)
---@field call fun(name: '[悬浮信息]武将信息同步_import', 玩家id: integer, 武将名: string, 待对齐控件: any, 是否商店: boolean, 显隐: boolean)
---@field call fun(name: '游戏加载流程_import', 加载时间: number)
---@field call fun(name: '备战区刷新_import', 玩家id: integer)
---@field call fun(name: '[悬浮信息]名品信息同步_import', 玩家id: integer, 名品名: string, 品级: integer, 待对齐控件: any, 是否商店: boolean, 显隐: boolean)
---@field call fun(name: '备战区排序_import', 玩家id: integer, 待排序槽位: integer)
---@field call fun(name: '悬赏开始_import', 玩家id: integer, 悬赏id: integer)
---@field call fun(name: '招募武将_import', 玩家id: integer, 槽位: integer, 来源id: integer)
---@field call fun(name: '回合开始_import')
---@field call fun(name: '[显示层]寻访结果同步_import', 玩家id: integer, 槽位: integer, 事件id: integer)
---@field call fun(name: '活动开始_import', 玩家id: integer, 活动id: integer)
---@field call fun(name: '文案同步_import', 玩家id: integer)
---@field call fun(name: 'HUD同步_import', 玩家id: integer, 界面id: integer)
---@field call fun(name: '敌人提示同步_import', 玩家id: integer)
---@field call fun(name: '库房刷新_import', 玩家id: integer)
---@field call fun(name: '[显示层]引荐结果同步_import', 玩家id: integer, 槽位: integer)
---@field call fun(name: '名品属性赋值_import', 玩家id: integer, 名品: Item, 名品品级: integer)
---@field call fun(name: '游戏开始_import')
---@field call fun(name: '抽武将_import', 玩家id: integer, 类型id: integer)
---@field call fun(name: '购买名品_import', 玩家id: integer, 槽位: integer)
---@field call fun(name: '升阶武将_import', 玩家id: integer, 武将: Unit)
---@field call fun(name: '[悬浮信息]通用悬浮提示_import', 玩家id: integer, 提示内容: string, 待对齐控件: any, 方向: integer, 显隐: boolean)
---@field call fun(name: '悬赏结算_import', 玩家id: integer, 悬赏id: integer)
---@field call fun(name: '敌方单位出生同步_import', 玩家id: integer, 敌人单位: Unit)
---@field call fun(name: '银两试炼结算_import', 玩家id: integer)
---@field call fun(name: '游戏结算_import', 结算时间: number, 胜利: boolean)
---@field call fun(name: '出场武将变量排序_import', 玩家id: integer, 待排序槽位: integer)
---@field call fun(name: '军需处刷新_import', 玩家id: integer, 商店id: integer, 是否免费: boolean)
---@field call fun(name: '回合刷兵动作_import', 动作id: integer)
---@field call fun(name: '回合指示器同步_import', 本回合间隔: number)
---@field call fun(name: '建筑摆放_import', 玩家: Player, 建造单位: Unit, 建造技能: Ability)
---@field call fun(name: '部署武将_import', 玩家id: integer, 武将建筑: Unit, 真实索引: integer, 总索引: integer, 位阶: integer)
---@field call fun(name: '列传判定_import', 玩家id: integer, 武将: Unit, 武将名: string, 目的地: integer)
---@field call fun(name: '删除武将_import', 玩家id: integer, 武将: Unit, 是否返还资源: boolean)
---@field call fun(name: '[悬浮信息]战法信息同步_import', 玩家id: integer, 武将: Unit, 战法槽位: integer, 待对齐控件: any, 显隐: boolean)
---@field call fun(name: '[显示层]南兵北器结果同步_import', 玩家id: integer, 槽位: integer, 事件id: integer)
---@field call fun(name: '活动刷兵动作_import', 玩家id: integer, 活动id: integer)

---@diagnostic disable: invisible

y3.eca = y3.eca or {}
y3.eca.register_custom_event_impl = y3.eca.register_custom_event_impl or function (name, impl) end
y3.eca.register_custom_event_resolve = y3.eca.register_custom_event_resolve or function (name, resolve) end

y3.eca.register_custom_event_impl('玩家加载项_import', function (_, 玩家id, 加载项id)
    y3.game.send_custom_event(1336439815, {
        ["玩家id"] = 玩家id,
        ["加载项id"] = 加载项id
    })
end)

y3.eca.register_custom_event_impl('游戏加载项_import', function (_, 加载项id)
    y3.game.send_custom_event(1211828236, {
        ["加载项id"] = 加载项id
    })
end)

y3.eca.register_custom_event_impl('伤害统计显示同步_import', function (_, 玩家id, 同步id)
    y3.game.send_custom_event(1177144204, {
        ["玩家id"] = 玩家id,
        ["同步id"] = 同步id
    })
end)

y3.eca.register_custom_event_impl('武将面板刷新_import', function (_, 玩家id, 武将, 类型id)
    y3.game.send_custom_event(1502009996, {
        ["玩家id"] = 玩家id,
        ["武将"] = y3.py_converter.lua_to_py_by_lua_type('Unit', 武将),
        ["类型id"] = 类型id
    })
end)

y3.eca.register_custom_event_impl('[悬浮信息]列传信息同步_import', function (_, 玩家id, 列传名, 待对齐控件, 显隐)
    y3.game.send_custom_event(2068197522, {
        ["玩家id"] = 玩家id,
        ["列传名"] = 列传名,
        ["待对齐控件"] = y3.py_converter.lua_to_py_by_lua_type('any', 待对齐控件),
        ["显隐"] = 显隐
    })
end)

y3.eca.register_custom_event_impl('中控台刷新_import', function (_, 玩家id)
    y3.game.send_custom_event(1364489755, {
        ["玩家id"] = 玩家id
    })
end)

y3.eca.register_custom_event_impl('[悬浮信息]武将信息同步_import', function (_, 玩家id, 武将名, 待对齐控件, 是否商店, 显隐)
    y3.game.send_custom_event(1603143332, {
        ["玩家id"] = 玩家id,
        ["武将名"] = 武将名,
        ["待对齐控件"] = y3.py_converter.lua_to_py_by_lua_type('any', 待对齐控件),
        ["是否商店"] = 是否商店,
        ["显隐"] = 显隐
    })
end)

y3.eca.register_custom_event_impl('游戏加载流程_import', function (_, 加载时间)
    y3.game.send_custom_event(1176440746, {
        ["加载时间"] = 加载时间
    })
end)

y3.eca.register_custom_event_impl('备战区刷新_import', function (_, 玩家id)
    y3.game.send_custom_event(2007056143, {
        ["玩家id"] = 玩家id
    })
end)

y3.eca.register_custom_event_impl('[悬浮信息]名品信息同步_import', function (_, 玩家id, 名品名, 品级, 待对齐控件, 是否商店, 显隐)
    y3.game.send_custom_event(2095439531, {
        ["玩家id"] = 玩家id,
        ["名品名"] = 名品名,
        ["品级"] = 品级,
        ["待对齐控件"] = y3.py_converter.lua_to_py_by_lua_type('any', 待对齐控件),
        ["是否商店"] = 是否商店,
        ["显隐"] = 显隐
    })
end)

y3.eca.register_custom_event_impl('备战区排序_import', function (_, 玩家id, 待排序槽位)
    y3.game.send_custom_event(1234832047, {
        ["玩家id"] = 玩家id,
        ["待排序槽位"] = 待排序槽位
    })
end)

y3.eca.register_custom_event_impl('悬赏开始_import', function (_, 玩家id, 悬赏id)
    y3.game.send_custom_event(1038785718, {
        ["玩家id"] = 玩家id,
        ["悬赏id"] = 悬赏id
    })
end)

y3.eca.register_custom_event_impl('招募武将_import', function (_, 玩家id, 槽位, 来源id)
    y3.game.send_custom_event(1542103369, {
        ["玩家id"] = 玩家id,
        ["槽位"] = 槽位,
        ["来源id"] = 来源id
    })
end)

y3.eca.register_custom_event_impl('回合开始_import', function (_)
    y3.game.send_custom_event(1652038731, {

    })
end)

y3.eca.register_custom_event_impl('[显示层]寻访结果同步_import', function (_, 玩家id, 槽位, 事件id)
    y3.game.send_custom_event(1373066316, {
        ["玩家id"] = 玩家id,
        ["槽位"] = 槽位,
        ["事件id"] = 事件id
    })
end)

y3.eca.register_custom_event_impl('活动开始_import', function (_, 玩家id, 活动id)
    y3.game.send_custom_event(1658657869, {
        ["玩家id"] = 玩家id,
        ["活动id"] = 活动id
    })
end)

y3.eca.register_custom_event_impl('文案同步_import', function (_, 玩家id)
    y3.game.send_custom_event(1550168528, {
        ["玩家id"] = 玩家id
    })
end)

y3.eca.register_custom_event_impl('HUD同步_import', function (_, 玩家id, 界面id)
    y3.game.send_custom_event(2065862999, {
        ["玩家id"] = 玩家id,
        ["界面id"] = 界面id
    })
end)

y3.eca.register_custom_event_impl('敌人提示同步_import', function (_, 玩家id)
    y3.game.send_custom_event(1751386202, {
        ["玩家id"] = 玩家id
    })
end)

y3.eca.register_custom_event_impl('库房刷新_import', function (_, 玩家id)
    y3.game.send_custom_event(2044591454, {
        ["玩家id"] = 玩家id
    })
end)

y3.eca.register_custom_event_impl('[显示层]引荐结果同步_import', function (_, 玩家id, 槽位)
    y3.game.send_custom_event(1784107358, {
        ["玩家id"] = 玩家id,
        ["槽位"] = 槽位
    })
end)

y3.eca.register_custom_event_impl('名品属性赋值_import', function (_, 玩家id, 名品, 名品品级)
    y3.game.send_custom_event(1450934820, {
        ["玩家id"] = 玩家id,
        ["名品"] = y3.py_converter.lua_to_py_by_lua_type('Item', 名品),
        ["名品品级"] = 名品品级
    })
end)

y3.eca.register_custom_event_impl('游戏开始_import', function (_)
    y3.game.send_custom_event(1236923621, {

    })
end)

y3.eca.register_custom_event_impl('抽武将_import', function (_, 玩家id, 类型id)
    y3.game.send_custom_event(1297879272, {
        ["玩家id"] = 玩家id,
        ["类型id"] = 类型id
    })
end)

y3.eca.register_custom_event_impl('购买名品_import', function (_, 玩家id, 槽位)
    y3.game.send_custom_event(1578561129, {
        ["玩家id"] = 玩家id,
        ["槽位"] = 槽位
    })
end)

y3.eca.register_custom_event_impl('升阶武将_import', function (_, 玩家id, 武将)
    y3.game.send_custom_event(1620987796, {
        ["玩家id"] = 玩家id,
        ["武将"] = y3.py_converter.lua_to_py_by_lua_type('Unit', 武将)
    })
end)

y3.eca.register_custom_event_impl('[悬浮信息]通用悬浮提示_import', function (_, 玩家id, 提示内容, 待对齐控件, 方向, 显隐)
    y3.game.send_custom_event(1117330810, {
        ["玩家id"] = 玩家id,
        ["提示内容"] = 提示内容,
        ["待对齐控件"] = y3.py_converter.lua_to_py_by_lua_type('any', 待对齐控件),
        ["方向"] = 方向,
        ["显隐"] = 显隐
    })
end)

y3.eca.register_custom_event_impl('悬赏结算_import', function (_, 玩家id, 悬赏id)
    y3.game.send_custom_event(1547101308, {
        ["玩家id"] = 玩家id,
        ["悬赏id"] = 悬赏id
    })
end)

y3.eca.register_custom_event_impl('敌方单位出生同步_import', function (_, 玩家id, 敌人单位)
    y3.game.send_custom_event(1498047838, {
        ["玩家id"] = 玩家id,
        ["敌人单位"] = y3.py_converter.lua_to_py_by_lua_type('Unit', 敌人单位)
    })
end)

y3.eca.register_custom_event_impl('银两试炼结算_import', function (_, 玩家id)
    y3.game.send_custom_event(1210493488, {
        ["玩家id"] = 玩家id
    })
end)

y3.eca.register_custom_event_impl('游戏结算_import', function (_, 结算时间, 胜利)
    y3.game.send_custom_event(1759117979, {
        ["结算时间"] = 结算时间,
        ["胜利"] = 胜利
    })
end)

y3.eca.register_custom_event_impl('出场武将变量排序_import', function (_, 玩家id, 待排序槽位)
    y3.game.send_custom_event(1840797678, {
        ["玩家id"] = 玩家id,
        ["待排序槽位"] = 待排序槽位
    })
end)

y3.eca.register_custom_event_impl('军需处刷新_import', function (_, 玩家id, 商店id, 是否免费)
    y3.game.send_custom_event(1307503251, {
        ["玩家id"] = 玩家id,
        ["商店id"] = 商店id,
        ["是否免费"] = 是否免费
    })
end)

y3.eca.register_custom_event_impl('回合刷兵动作_import', function (_, 动作id)
    y3.game.send_custom_event(1546957207, {
        ["动作id"] = 动作id
    })
end)

y3.eca.register_custom_event_impl('回合指示器同步_import', function (_, 本回合间隔)
    y3.game.send_custom_event(1301487774, {
        ["本回合间隔"] = 本回合间隔
    })
end)

y3.eca.register_custom_event_impl('建筑摆放_import', function (_, 玩家, 建造单位, 建造技能)
    y3.game.send_custom_event(1402924002, {
        ["玩家"] = y3.py_converter.lua_to_py_by_lua_type('Player', 玩家),
        ["建造单位"] = y3.py_converter.lua_to_py_by_lua_type('Unit', 建造单位),
        ["建造技能"] = y3.py_converter.lua_to_py_by_lua_type('Ability', 建造技能)
    })
end)

y3.eca.register_custom_event_impl('部署武将_import', function (_, 玩家id, 武将建筑, 真实索引, 总索引, 位阶)
    y3.game.send_custom_event(2065853290, {
        ["玩家id"] = 玩家id,
        ["武将建筑"] = y3.py_converter.lua_to_py_by_lua_type('Unit', 武将建筑),
        ["真实索引"] = 真实索引,
        ["总索引"] = 总索引,
        ["位阶"] = 位阶
    })
end)

y3.eca.register_custom_event_impl('列传判定_import', function (_, 玩家id, 武将, 武将名, 目的地)
    y3.game.send_custom_event(1768743666, {
        ["玩家id"] = 玩家id,
        ["武将"] = y3.py_converter.lua_to_py_by_lua_type('Unit', 武将),
        ["武将名"] = 武将名,
        ["目的地"] = 目的地
    })
end)

y3.eca.register_custom_event_impl('删除武将_import', function (_, 玩家id, 武将, 是否返还资源)
    y3.game.send_custom_event(1627754136, {
        ["玩家id"] = 玩家id,
        ["武将"] = y3.py_converter.lua_to_py_by_lua_type('Unit', 武将),
        ["是否返还资源"] = 是否返还资源
    })
end)

y3.eca.register_custom_event_impl('[悬浮信息]战法信息同步_import', function (_, 玩家id, 武将, 战法槽位, 待对齐控件, 显隐)
    y3.game.send_custom_event(1661424560, {
        ["玩家id"] = 玩家id,
        ["武将"] = y3.py_converter.lua_to_py_by_lua_type('Unit', 武将),
        ["战法槽位"] = 战法槽位,
        ["待对齐控件"] = y3.py_converter.lua_to_py_by_lua_type('any', 待对齐控件),
        ["显隐"] = 显隐
    })
end)

y3.eca.register_custom_event_impl('[显示层]南兵北器结果同步_import', function (_, 玩家id, 槽位, 事件id)
    y3.game.send_custom_event(1953660744, {
        ["玩家id"] = 玩家id,
        ["槽位"] = 槽位,
        ["事件id"] = 事件id
    })
end)

y3.eca.register_custom_event_impl('活动刷兵动作_import', function (_, 玩家id, 活动id)
    y3.game.send_custom_event(1922057099, {
        ["玩家id"] = 玩家id,
        ["活动id"] = 活动id
    })
end)

y3.const.CustomEventName = y3.const.CustomEventName or {}

y3.const.CustomEventName['玩家加载项_import'] = 1336439815
y3.const.CustomEventName['游戏加载项_import'] = 1211828236
y3.const.CustomEventName['伤害统计显示同步_import'] = 1177144204
y3.const.CustomEventName['武将面板刷新_import'] = 1502009996
y3.const.CustomEventName['[悬浮信息]列传信息同步_import'] = 2068197522
y3.const.CustomEventName['中控台刷新_import'] = 1364489755
y3.const.CustomEventName['[悬浮信息]武将信息同步_import'] = 1603143332
y3.const.CustomEventName['游戏加载流程_import'] = 1176440746
y3.const.CustomEventName['备战区刷新_import'] = 2007056143
y3.const.CustomEventName['[悬浮信息]名品信息同步_import'] = 2095439531
y3.const.CustomEventName['备战区排序_import'] = 1234832047
y3.const.CustomEventName['悬赏开始_import'] = 1038785718
y3.const.CustomEventName['招募武将_import'] = 1542103369
y3.const.CustomEventName['回合开始_import'] = 1652038731
y3.const.CustomEventName['[显示层]寻访结果同步_import'] = 1373066316
y3.const.CustomEventName['活动开始_import'] = 1658657869
y3.const.CustomEventName['文案同步_import'] = 1550168528
y3.const.CustomEventName['HUD同步_import'] = 2065862999
y3.const.CustomEventName['敌人提示同步_import'] = 1751386202
y3.const.CustomEventName['库房刷新_import'] = 2044591454
y3.const.CustomEventName['[显示层]引荐结果同步_import'] = 1784107358
y3.const.CustomEventName['名品属性赋值_import'] = 1450934820
y3.const.CustomEventName['游戏开始_import'] = 1236923621
y3.const.CustomEventName['抽武将_import'] = 1297879272
y3.const.CustomEventName['购买名品_import'] = 1578561129
y3.const.CustomEventName['升阶武将_import'] = 1620987796
y3.const.CustomEventName['[悬浮信息]通用悬浮提示_import'] = 1117330810
y3.const.CustomEventName['悬赏结算_import'] = 1547101308
y3.const.CustomEventName['敌方单位出生同步_import'] = 1498047838
y3.const.CustomEventName['银两试炼结算_import'] = 1210493488
y3.const.CustomEventName['游戏结算_import'] = 1759117979
y3.const.CustomEventName['出场武将变量排序_import'] = 1840797678
y3.const.CustomEventName['军需处刷新_import'] = 1307503251
y3.const.CustomEventName['回合刷兵动作_import'] = 1546957207
y3.const.CustomEventName['回合指示器同步_import'] = 1301487774
y3.const.CustomEventName['建筑摆放_import'] = 1402924002
y3.const.CustomEventName['部署武将_import'] = 2065853290
y3.const.CustomEventName['列传判定_import'] = 1768743666
y3.const.CustomEventName['删除武将_import'] = 1627754136
y3.const.CustomEventName['[悬浮信息]战法信息同步_import'] = 1661424560
y3.const.CustomEventName['[显示层]南兵北器结果同步_import'] = 1953660744
y3.const.CustomEventName['活动刷兵动作_import'] = 1922057099

---@enum(key, partial) y3.Const.CustomEventName
local CustomEventName = {
    ['玩家加载项_import'] = 1336439815,
    ['游戏加载项_import'] = 1211828236,
    ['伤害统计显示同步_import'] = 1177144204,
    ['武将面板刷新_import'] = 1502009996,
    ['[悬浮信息]列传信息同步_import'] = 2068197522,
    ['中控台刷新_import'] = 1364489755,
    ['[悬浮信息]武将信息同步_import'] = 1603143332,
    ['游戏加载流程_import'] = 1176440746,
    ['备战区刷新_import'] = 2007056143,
    ['[悬浮信息]名品信息同步_import'] = 2095439531,
    ['备战区排序_import'] = 1234832047,
    ['悬赏开始_import'] = 1038785718,
    ['招募武将_import'] = 1542103369,
    ['回合开始_import'] = 1652038731,
    ['[显示层]寻访结果同步_import'] = 1373066316,
    ['活动开始_import'] = 1658657869,
    ['文案同步_import'] = 1550168528,
    ['HUD同步_import'] = 2065862999,
    ['敌人提示同步_import'] = 1751386202,
    ['库房刷新_import'] = 2044591454,
    ['[显示层]引荐结果同步_import'] = 1784107358,
    ['名品属性赋值_import'] = 1450934820,
    ['游戏开始_import'] = 1236923621,
    ['抽武将_import'] = 1297879272,
    ['购买名品_import'] = 1578561129,
    ['升阶武将_import'] = 1620987796,
    ['[悬浮信息]通用悬浮提示_import'] = 1117330810,
    ['悬赏结算_import'] = 1547101308,
    ['敌方单位出生同步_import'] = 1498047838,
    ['银两试炼结算_import'] = 1210493488,
    ['游戏结算_import'] = 1759117979,
    ['出场武将变量排序_import'] = 1840797678,
    ['军需处刷新_import'] = 1307503251,
    ['回合刷兵动作_import'] = 1546957207,
    ['回合指示器同步_import'] = 1301487774,
    ['建筑摆放_import'] = 1402924002,
    ['部署武将_import'] = 2065853290,
    ['列传判定_import'] = 1768743666,
    ['删除武将_import'] = 1627754136,
    ['[悬浮信息]战法信息同步_import'] = 1661424560,
    ['[显示层]南兵北器结果同步_import'] = 1953660744,
    ['活动刷兵动作_import'] = 1922057099,
}

y3.eca.register_custom_event_resolve("玩家加载项_import", function (data)
    data.name = "玩家加载项_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["加载项id"] = data.c_param_dict["加载项id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("游戏加载项_import", function (data)
    data.name = "游戏加载项_import"
    data.data = {
        ["加载项id"] = data.c_param_dict["加载项id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("伤害统计显示同步_import", function (data)
    data.name = "伤害统计显示同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["同步id"] = data.c_param_dict["同步id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("武将面板刷新_import", function (data)
    data.name = "武将面板刷新_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["武将"] = y3.py_converter.py_to_lua_by_lua_type('Unit', data.c_param_dict["武将"]),
        ["类型id"] = data.c_param_dict["类型id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("[悬浮信息]列传信息同步_import", function (data)
    data.name = "[悬浮信息]列传信息同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["列传名"] = data.c_param_dict["列传名"],
        ["待对齐控件"] = y3.py_converter.py_to_lua_by_lua_type('any', data.c_param_dict["待对齐控件"]),
        ["显隐"] = data.c_param_dict["显隐"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("中控台刷新_import", function (data)
    data.name = "中控台刷新_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("[悬浮信息]武将信息同步_import", function (data)
    data.name = "[悬浮信息]武将信息同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["武将名"] = data.c_param_dict["武将名"],
        ["待对齐控件"] = y3.py_converter.py_to_lua_by_lua_type('any', data.c_param_dict["待对齐控件"]),
        ["是否商店"] = data.c_param_dict["是否商店"],
        ["显隐"] = data.c_param_dict["显隐"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("游戏加载流程_import", function (data)
    data.name = "游戏加载流程_import"
    data.data = {
        ["加载时间"] = data.c_param_dict["加载时间"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("备战区刷新_import", function (data)
    data.name = "备战区刷新_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("[悬浮信息]名品信息同步_import", function (data)
    data.name = "[悬浮信息]名品信息同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["名品名"] = data.c_param_dict["名品名"],
        ["品级"] = data.c_param_dict["品级"],
        ["待对齐控件"] = y3.py_converter.py_to_lua_by_lua_type('any', data.c_param_dict["待对齐控件"]),
        ["是否商店"] = data.c_param_dict["是否商店"],
        ["显隐"] = data.c_param_dict["显隐"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("备战区排序_import", function (data)
    data.name = "备战区排序_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["待排序槽位"] = data.c_param_dict["待排序槽位"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("悬赏开始_import", function (data)
    data.name = "悬赏开始_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["悬赏id"] = data.c_param_dict["悬赏id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("招募武将_import", function (data)
    data.name = "招募武将_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["槽位"] = data.c_param_dict["槽位"],
        ["来源id"] = data.c_param_dict["来源id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("回合开始_import", function (data)
    data.name = "回合开始_import"
    data.data = {

    }
    return data
end)
y3.eca.register_custom_event_resolve("[显示层]寻访结果同步_import", function (data)
    data.name = "[显示层]寻访结果同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["槽位"] = data.c_param_dict["槽位"],
        ["事件id"] = data.c_param_dict["事件id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("活动开始_import", function (data)
    data.name = "活动开始_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["活动id"] = data.c_param_dict["活动id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("文案同步_import", function (data)
    data.name = "文案同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("HUD同步_import", function (data)
    data.name = "HUD同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["界面id"] = data.c_param_dict["界面id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("敌人提示同步_import", function (data)
    data.name = "敌人提示同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("库房刷新_import", function (data)
    data.name = "库房刷新_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("[显示层]引荐结果同步_import", function (data)
    data.name = "[显示层]引荐结果同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["槽位"] = data.c_param_dict["槽位"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("名品属性赋值_import", function (data)
    data.name = "名品属性赋值_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["名品"] = y3.py_converter.py_to_lua_by_lua_type('Item', data.c_param_dict["名品"]),
        ["名品品级"] = data.c_param_dict["名品品级"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("游戏开始_import", function (data)
    data.name = "游戏开始_import"
    data.data = {

    }
    return data
end)
y3.eca.register_custom_event_resolve("抽武将_import", function (data)
    data.name = "抽武将_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["类型id"] = data.c_param_dict["类型id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("购买名品_import", function (data)
    data.name = "购买名品_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["槽位"] = data.c_param_dict["槽位"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("升阶武将_import", function (data)
    data.name = "升阶武将_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["武将"] = y3.py_converter.py_to_lua_by_lua_type('Unit', data.c_param_dict["武将"]),
    }
    return data
end)
y3.eca.register_custom_event_resolve("[悬浮信息]通用悬浮提示_import", function (data)
    data.name = "[悬浮信息]通用悬浮提示_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["提示内容"] = data.c_param_dict["提示内容"],
        ["待对齐控件"] = y3.py_converter.py_to_lua_by_lua_type('any', data.c_param_dict["待对齐控件"]),
        ["方向"] = data.c_param_dict["方向"],
        ["显隐"] = data.c_param_dict["显隐"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("悬赏结算_import", function (data)
    data.name = "悬赏结算_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["悬赏id"] = data.c_param_dict["悬赏id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("敌方单位出生同步_import", function (data)
    data.name = "敌方单位出生同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["敌人单位"] = y3.py_converter.py_to_lua_by_lua_type('Unit', data.c_param_dict["敌人单位"]),
    }
    return data
end)
y3.eca.register_custom_event_resolve("银两试炼结算_import", function (data)
    data.name = "银两试炼结算_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("游戏结算_import", function (data)
    data.name = "游戏结算_import"
    data.data = {
        ["结算时间"] = data.c_param_dict["结算时间"],
        ["胜利"] = data.c_param_dict["胜利"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("出场武将变量排序_import", function (data)
    data.name = "出场武将变量排序_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["待排序槽位"] = data.c_param_dict["待排序槽位"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("军需处刷新_import", function (data)
    data.name = "军需处刷新_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["商店id"] = data.c_param_dict["商店id"],
        ["是否免费"] = data.c_param_dict["是否免费"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("回合刷兵动作_import", function (data)
    data.name = "回合刷兵动作_import"
    data.data = {
        ["动作id"] = data.c_param_dict["动作id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("回合指示器同步_import", function (data)
    data.name = "回合指示器同步_import"
    data.data = {
        ["本回合间隔"] = data.c_param_dict["本回合间隔"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("建筑摆放_import", function (data)
    data.name = "建筑摆放_import"
    data.data = {
        ["玩家"] = y3.py_converter.py_to_lua_by_lua_type('Player', data.c_param_dict["玩家"]),
        ["建造单位"] = y3.py_converter.py_to_lua_by_lua_type('Unit', data.c_param_dict["建造单位"]),
        ["建造技能"] = y3.py_converter.py_to_lua_by_lua_type('Ability', data.c_param_dict["建造技能"]),
    }
    return data
end)
y3.eca.register_custom_event_resolve("部署武将_import", function (data)
    data.name = "部署武将_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["武将建筑"] = y3.py_converter.py_to_lua_by_lua_type('Unit', data.c_param_dict["武将建筑"]),
        ["真实索引"] = data.c_param_dict["真实索引"],
        ["总索引"] = data.c_param_dict["总索引"],
        ["位阶"] = data.c_param_dict["位阶"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("列传判定_import", function (data)
    data.name = "列传判定_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["武将"] = y3.py_converter.py_to_lua_by_lua_type('Unit', data.c_param_dict["武将"]),
        ["武将名"] = data.c_param_dict["武将名"],
        ["目的地"] = data.c_param_dict["目的地"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("删除武将_import", function (data)
    data.name = "删除武将_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["武将"] = y3.py_converter.py_to_lua_by_lua_type('Unit', data.c_param_dict["武将"]),
        ["是否返还资源"] = data.c_param_dict["是否返还资源"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("[悬浮信息]战法信息同步_import", function (data)
    data.name = "[悬浮信息]战法信息同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["武将"] = y3.py_converter.py_to_lua_by_lua_type('Unit', data.c_param_dict["武将"]),
        ["战法槽位"] = data.c_param_dict["战法槽位"],
        ["待对齐控件"] = y3.py_converter.py_to_lua_by_lua_type('any', data.c_param_dict["待对齐控件"]),
        ["显隐"] = data.c_param_dict["显隐"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("[显示层]南兵北器结果同步_import", function (data)
    data.name = "[显示层]南兵北器结果同步_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["槽位"] = data.c_param_dict["槽位"],
        ["事件id"] = data.c_param_dict["事件id"],
    }
    return data
end)
y3.eca.register_custom_event_resolve("活动刷兵动作_import", function (data)
    data.name = "活动刷兵动作_import"
    data.data = {
        ["玩家id"] = data.c_param_dict["玩家id"],
        ["活动id"] = data.c_param_dict["活动id"],
    }
    return data
end)

---@alias EventParam.游戏-消息.玩家加载项_import { c_param_1: 1336439815, c_param_dict: py.Dict, event: "玩家加载项_import", data: { ["玩家id"]: integer, ["加载项id"]: integer } }
---@alias EventParam.游戏-消息.游戏加载项_import { c_param_1: 1211828236, c_param_dict: py.Dict, event: "游戏加载项_import", data: { ["加载项id"]: integer } }
---@alias EventParam.游戏-消息.伤害统计显示同步_import { c_param_1: 1177144204, c_param_dict: py.Dict, event: "伤害统计显示同步_import", data: { ["玩家id"]: integer, ["同步id"]: integer } }
---@alias EventParam.游戏-消息.武将面板刷新_import { c_param_1: 1502009996, c_param_dict: py.Dict, event: "武将面板刷新_import", data: { ["玩家id"]: integer, ["武将"]: Unit, ["类型id"]: integer } }
---@alias EventParam.游戏-消息._悬浮信息_列传信息同步_import { c_param_1: 2068197522, c_param_dict: py.Dict, event: "[悬浮信息]列传信息同步_import", data: { ["玩家id"]: integer, ["列传名"]: string, ["待对齐控件"]: any, ["显隐"]: boolean } }
---@alias EventParam.游戏-消息.中控台刷新_import { c_param_1: 1364489755, c_param_dict: py.Dict, event: "中控台刷新_import", data: { ["玩家id"]: integer } }
---@alias EventParam.游戏-消息._悬浮信息_武将信息同步_import { c_param_1: 1603143332, c_param_dict: py.Dict, event: "[悬浮信息]武将信息同步_import", data: { ["玩家id"]: integer, ["武将名"]: string, ["待对齐控件"]: any, ["是否商店"]: boolean, ["显隐"]: boolean } }
---@alias EventParam.游戏-消息.游戏加载流程_import { c_param_1: 1176440746, c_param_dict: py.Dict, event: "游戏加载流程_import", data: { ["加载时间"]: number } }
---@alias EventParam.游戏-消息.备战区刷新_import { c_param_1: 2007056143, c_param_dict: py.Dict, event: "备战区刷新_import", data: { ["玩家id"]: integer } }
---@alias EventParam.游戏-消息._悬浮信息_名品信息同步_import { c_param_1: 2095439531, c_param_dict: py.Dict, event: "[悬浮信息]名品信息同步_import", data: { ["玩家id"]: integer, ["名品名"]: string, ["品级"]: integer, ["待对齐控件"]: any, ["是否商店"]: boolean, ["显隐"]: boolean } }
---@alias EventParam.游戏-消息.备战区排序_import { c_param_1: 1234832047, c_param_dict: py.Dict, event: "备战区排序_import", data: { ["玩家id"]: integer, ["待排序槽位"]: integer } }
---@alias EventParam.游戏-消息.悬赏开始_import { c_param_1: 1038785718, c_param_dict: py.Dict, event: "悬赏开始_import", data: { ["玩家id"]: integer, ["悬赏id"]: integer } }
---@alias EventParam.游戏-消息.招募武将_import { c_param_1: 1542103369, c_param_dict: py.Dict, event: "招募武将_import", data: { ["玩家id"]: integer, ["槽位"]: integer, ["来源id"]: integer } }
---@alias EventParam.游戏-消息.回合开始_import { c_param_1: 1652038731, c_param_dict: py.Dict, event: "回合开始_import", data: {  } }
---@alias EventParam.游戏-消息._显示层_寻访结果同步_import { c_param_1: 1373066316, c_param_dict: py.Dict, event: "[显示层]寻访结果同步_import", data: { ["玩家id"]: integer, ["槽位"]: integer, ["事件id"]: integer } }
---@alias EventParam.游戏-消息.活动开始_import { c_param_1: 1658657869, c_param_dict: py.Dict, event: "活动开始_import", data: { ["玩家id"]: integer, ["活动id"]: integer } }
---@alias EventParam.游戏-消息.文案同步_import { c_param_1: 1550168528, c_param_dict: py.Dict, event: "文案同步_import", data: { ["玩家id"]: integer } }
---@alias EventParam.游戏-消息.HUD同步_import { c_param_1: 2065862999, c_param_dict: py.Dict, event: "HUD同步_import", data: { ["玩家id"]: integer, ["界面id"]: integer } }
---@alias EventParam.游戏-消息.敌人提示同步_import { c_param_1: 1751386202, c_param_dict: py.Dict, event: "敌人提示同步_import", data: { ["玩家id"]: integer } }
---@alias EventParam.游戏-消息.库房刷新_import { c_param_1: 2044591454, c_param_dict: py.Dict, event: "库房刷新_import", data: { ["玩家id"]: integer } }
---@alias EventParam.游戏-消息._显示层_引荐结果同步_import { c_param_1: 1784107358, c_param_dict: py.Dict, event: "[显示层]引荐结果同步_import", data: { ["玩家id"]: integer, ["槽位"]: integer } }
---@alias EventParam.游戏-消息.名品属性赋值_import { c_param_1: 1450934820, c_param_dict: py.Dict, event: "名品属性赋值_import", data: { ["玩家id"]: integer, ["名品"]: Item, ["名品品级"]: integer } }
---@alias EventParam.游戏-消息.游戏开始_import { c_param_1: 1236923621, c_param_dict: py.Dict, event: "游戏开始_import", data: {  } }
---@alias EventParam.游戏-消息.抽武将_import { c_param_1: 1297879272, c_param_dict: py.Dict, event: "抽武将_import", data: { ["玩家id"]: integer, ["类型id"]: integer } }
---@alias EventParam.游戏-消息.购买名品_import { c_param_1: 1578561129, c_param_dict: py.Dict, event: "购买名品_import", data: { ["玩家id"]: integer, ["槽位"]: integer } }
---@alias EventParam.游戏-消息.升阶武将_import { c_param_1: 1620987796, c_param_dict: py.Dict, event: "升阶武将_import", data: { ["玩家id"]: integer, ["武将"]: Unit } }
---@alias EventParam.游戏-消息._悬浮信息_通用悬浮提示_import { c_param_1: 1117330810, c_param_dict: py.Dict, event: "[悬浮信息]通用悬浮提示_import", data: { ["玩家id"]: integer, ["提示内容"]: string, ["待对齐控件"]: any, ["方向"]: integer, ["显隐"]: boolean } }
---@alias EventParam.游戏-消息.悬赏结算_import { c_param_1: 1547101308, c_param_dict: py.Dict, event: "悬赏结算_import", data: { ["玩家id"]: integer, ["悬赏id"]: integer } }
---@alias EventParam.游戏-消息.敌方单位出生同步_import { c_param_1: 1498047838, c_param_dict: py.Dict, event: "敌方单位出生同步_import", data: { ["玩家id"]: integer, ["敌人单位"]: Unit } }
---@alias EventParam.游戏-消息.银两试炼结算_import { c_param_1: 1210493488, c_param_dict: py.Dict, event: "银两试炼结算_import", data: { ["玩家id"]: integer } }
---@alias EventParam.游戏-消息.游戏结算_import { c_param_1: 1759117979, c_param_dict: py.Dict, event: "游戏结算_import", data: { ["结算时间"]: number, ["胜利"]: boolean } }
---@alias EventParam.游戏-消息.出场武将变量排序_import { c_param_1: 1840797678, c_param_dict: py.Dict, event: "出场武将变量排序_import", data: { ["玩家id"]: integer, ["待排序槽位"]: integer } }
---@alias EventParam.游戏-消息.军需处刷新_import { c_param_1: 1307503251, c_param_dict: py.Dict, event: "军需处刷新_import", data: { ["玩家id"]: integer, ["商店id"]: integer, ["是否免费"]: boolean } }
---@alias EventParam.游戏-消息.回合刷兵动作_import { c_param_1: 1546957207, c_param_dict: py.Dict, event: "回合刷兵动作_import", data: { ["动作id"]: integer } }
---@alias EventParam.游戏-消息.回合指示器同步_import { c_param_1: 1301487774, c_param_dict: py.Dict, event: "回合指示器同步_import", data: { ["本回合间隔"]: number } }
---@alias EventParam.游戏-消息.建筑摆放_import { c_param_1: 1402924002, c_param_dict: py.Dict, event: "建筑摆放_import", data: { ["玩家"]: Player, ["建造单位"]: Unit, ["建造技能"]: Ability } }
---@alias EventParam.游戏-消息.部署武将_import { c_param_1: 2065853290, c_param_dict: py.Dict, event: "部署武将_import", data: { ["玩家id"]: integer, ["武将建筑"]: Unit, ["真实索引"]: integer, ["总索引"]: integer, ["位阶"]: integer } }
---@alias EventParam.游戏-消息.列传判定_import { c_param_1: 1768743666, c_param_dict: py.Dict, event: "列传判定_import", data: { ["玩家id"]: integer, ["武将"]: Unit, ["武将名"]: string, ["目的地"]: integer } }
---@alias EventParam.游戏-消息.删除武将_import { c_param_1: 1627754136, c_param_dict: py.Dict, event: "删除武将_import", data: { ["玩家id"]: integer, ["武将"]: Unit, ["是否返还资源"]: boolean } }
---@alias EventParam.游戏-消息._悬浮信息_战法信息同步_import { c_param_1: 1661424560, c_param_dict: py.Dict, event: "[悬浮信息]战法信息同步_import", data: { ["玩家id"]: integer, ["武将"]: Unit, ["战法槽位"]: integer, ["待对齐控件"]: any, ["显隐"]: boolean } }
---@alias EventParam.游戏-消息._显示层_南兵北器结果同步_import { c_param_1: 1953660744, c_param_dict: py.Dict, event: "[显示层]南兵北器结果同步_import", data: { ["玩家id"]: integer, ["槽位"]: integer, ["事件id"]: integer } }
---@alias EventParam.游戏-消息.活动刷兵动作_import { c_param_1: 1922057099, c_param_dict: py.Dict, event: "活动刷兵动作_import", data: { ["玩家id"]: integer, ["活动id"]: integer } }

---@class Game
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "玩家加载项_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.玩家加载项_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "游戏加载项_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.游戏加载项_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "伤害统计显示同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.伤害统计显示同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "武将面板刷新_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.武将面板刷新_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "[悬浮信息]列传信息同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息._悬浮信息_列传信息同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "中控台刷新_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.中控台刷新_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "[悬浮信息]武将信息同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息._悬浮信息_武将信息同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "游戏加载流程_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.游戏加载流程_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "备战区刷新_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.备战区刷新_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "[悬浮信息]名品信息同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息._悬浮信息_名品信息同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "备战区排序_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.备战区排序_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "悬赏开始_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.悬赏开始_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "招募武将_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.招募武将_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "回合开始_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.回合开始_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "[显示层]寻访结果同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息._显示层_寻访结果同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "活动开始_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.活动开始_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "文案同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.文案同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "HUD同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.HUD同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "敌人提示同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.敌人提示同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "库房刷新_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.库房刷新_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "[显示层]引荐结果同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息._显示层_引荐结果同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "名品属性赋值_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.名品属性赋值_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "游戏开始_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.游戏开始_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "抽武将_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.抽武将_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "购买名品_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.购买名品_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "升阶武将_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.升阶武将_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "[悬浮信息]通用悬浮提示_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息._悬浮信息_通用悬浮提示_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "悬赏结算_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.悬赏结算_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "敌方单位出生同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.敌方单位出生同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "银两试炼结算_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.银两试炼结算_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "游戏结算_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.游戏结算_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "出场武将变量排序_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.出场武将变量排序_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "军需处刷新_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.军需处刷新_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "回合刷兵动作_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.回合刷兵动作_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "回合指示器同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.回合指示器同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "建筑摆放_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.建筑摆放_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "部署武将_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.部署武将_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "列传判定_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.列传判定_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "删除武将_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.删除武将_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "[悬浮信息]战法信息同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息._悬浮信息_战法信息同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "[显示层]南兵北器结果同步_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息._显示层_南兵北器结果同步_import))
---@diagnostic disable-next-line: duplicate-doc-field
---@field event fun(self: Game, event: "游戏-消息", event_id: "活动刷兵动作_import", callback: fun(trigger: Trigger, data: EventParam.游戏-消息.活动刷兵动作_import))
