# 幸运之柱 JK's Pillars of Fortune
## v1.4.2 for MC26.3-26.4.x
- [简体中文](#zh_cn)
- [繁體中文](#zh_tw)
- [English](#en_us)

## Lang
语言可以在大厅出生点附近切换（初始有提示），同时设定好客户端语言效果更佳。

- 现在还支持繁体中文，感谢[@AlexCai2019](https://github.com/AlexCai2019)。

The language can be switched near the lobby spawn point (has hint in initial), and setting the client language in advance will be better.

## zh_cn
### 目录
1. [介绍](#介绍)

2. [设置](#设置)

3. [事件](#事件)

4. [道具](#道具)

5. [命令](#命令)

6. [更新日志](update_log.md)

### 介绍
玩家初始生成在各个柱子顶端，每隔一段时间获得随机物品，最终目标是活到最后。
- 若游戏模式为**幸运之钓**，则需要通过钓鱼获取物品。

本地图支持 2~12 人/队 游玩，若开启队伍模式，理论上人数不限。

如何开始：玩家站在**黄绿色混凝土**或**羊毛**上方等待即可。

服务器使用：在 `server.properties` 文件中调整 `spawn-protection=0`。

### 设置
所有设置都在大厅操作。

|设置项大类|设置项小类|描述|
|-|-|-|
|**随机物品给予**|分配模式|玩家获得的物品是否相同|
||数量|给予的物品个数|
||间隔秒数|每次获得物品的间隔|
||道具获取概率|选项包含 *默认/1%/2%/3%/4%/5%*|
|**柱子**|种类|包含随机，会被**地图**影响|
||高度|越大则顶部离地面越远|
||间距|越大则离其他柱子越远|
||中心柱子|选项包含 *已禁用/1×1/3×3*（默认 *已禁用*）|
|**地面**|种类|包含随机，会被**地图**影响|
||半径|越大则地面越宽|
||层数|越大则地面越厚|
||形状|选项包含 *●/■*（默认 *●*）|
|**杂项**|自然回血|玩家是否可吃普通食物回血|
||时间|选择白天黑夜及昼夜交替|
||夜视|玩家是否获得夜视效果|
||进度展示|可避免其他玩家知晓你是否获得某物品|
||列表生命值|可关闭显示|
||定位栏|展示经验栏上的玩家位置|
||动作栏倒计时|可关闭显示|
||事件进度条|可关闭显示|
||**预设**|设置项的预设|
|**地图**| \ |包含随机，将影响柱子和地面，开局时会显示名称，亦可自定义|
|**特殊规则**|颠倒模式|玩家初始获得「重力装置」*2，柱子将在地面下方生成，部分事件会被影响。|
||双倍生命值| \ |
||初始工具|玩家初始获得「挖掘一切」*1。|
||奖励箱|玩家初始获得「战利品箱」*1。|
||零摩擦弹性碰撞试验场|所有玩家和生物都没有摩擦力，碰撞均为弹性碰撞，且没有摔落伤害。|
||出生点保护|玩家初始被迷你版「囚笼」保护。|

以下设置在「游戏」附近调整。

|设置项|描述|
|-|-|
|**柱子数**|用于设定游玩人数或队伍数，选项包含 *自动/2/../12*|
|**队伍模式**|柱子数量不为 “自动” 时才可启用，有自选与随机分配，默认禁用|

### 事件
事件会在大厅展示，同时玩家可以选择是否启用。

|事件列表|描述|
|-|-|
|清理垃圾/幸运之帚（系统事件）|系统每 2 分钟清理一次掉落物。若有玩家死亡，下次清理时间增加 30 秒。|
|观众投票/幸运之票（观众事件）|观众可投票选择下一玩家事件。事件初始触发冷却为 30 秒时开启投票。|
|边界收缩|边界收缩方向：→← + ↓。最多触发 3 次。|
|无事发生|无事发生也是一种事件，开局时必出。|
|万箭齐发|所有玩家头上将不断生成箭。|
|熔岩地板|所有玩家脚下的方块会逐渐变成熔岩。黄色羊毛→橙色羊毛→红色羊毛→熔岩|
|雷霆之劫|给予随机玩家一发闪电束，同时随机附魔背包中的一格栏位。|
|月球漫步|所有玩家获得 跳跃提升 + 缓降 效果。|
|飞鸡来袭|随机选取 2 名玩家确定一条水平投影直线，在限高屏障处生成一只鸡，其沿此直线飞行途中会定时投放被激活的TNT。|
|连锁换位|所有玩家随机交换位置，也可能不会。|
|道具补给|接下来的 3 次物品给予将随机触发以下情况：1. 均有 60% 概率为道具。(80%) 2. 额外附赠随机附魔书。(10%) 3. 额外附赠随机药水。(10%)|
|天地封锁|每位玩家上下层级铺满屏障。|
|隐形涂层|所有实体隐形，玩家背包物品也不可见。|
|背叛之时|随机选中一名玩家转为全员敌对状态，其余玩家结成同一队伍。效果持续至下个事件触发时重置。|
|五谷丰登|残血玩家恢复满血，满血玩家获得一次随机道具抽取。|
|钢铁洪流|天上随机掉落铁质方块和生物。|
|吸星大法|玩家附近的掉落物会被自动吸附。|
|小孩模式|玩家尺寸变为原来的 1/2。效果持续至下个事件触发时重置。|
|触则生变|玩家接触的方块（不包括水＆熔岩）变为随机方块。效果持续至下个事件触发时重置。|
|万物归零|杀死场上所有非玩家生物（NPC）。|
|世界核平|将地图按十字分为四个区域，随机一处区域方块及实体被彻底抹除。最多触发 4 次。|

#### 事件+
事件+是原版事件的变种。

|事件列表|描述|
|-|-|
|万药齐发|所有玩家头上将不断生成药箭。|
|细雪地板|所有玩家脚下的方块会逐渐变成细雪。黄色羊毛→橙色羊毛→红色羊毛→细雪|
|雷霆万劫|给予至多 99 名随机玩家一发闪电束，同时随机附魔背包中的一格栏位。|
|失重漫步|所有玩家获得更强的 跳跃提升 + 无摔落伤害 效果。|
|鸡飞蛋打|随机选取 2 名玩家确定一条水平投影直线，在限高屏障处生成一只鸡，其沿此直线飞行途中会定时投放湮灭爆弹。|
|移形换影|所有玩家和生物随机交换位置，也可能不会。|
|道具空投|接下来的 3 次道具空投将随机触发以下情况：1. 任意道具。(80%) 2. 随机附魔书。(10%) 3. 随机药水。(10%)|
|天罗地网|每位玩家横向四周铺满屏障。|
|荧光涂层|所有实体发光。|
|卧底之时|随机一名玩家成为卧底，其身份不可见。效果持续至下个事件触发时重置。|
|雪上加霜|残血玩家失去一件道具，满血玩家受到 6 点伤害。|
|铜器时代|天上随机掉落铜质方块和生物。|
|斥星大法|玩家附近的掉落物会被自动排斥。|
|巨细无常|玩家尺寸变为原来的 50%~125%。效果持续至下个事件触发时重置。|
|范围生变|玩家接触的更大范围方块（不包括水＆熔岩）变为随机方块。效果持续至下个事件触发时重置。|
|镜像军团|复制场上所有非玩家生物（NPC）。|
|琥珀标本|将地图按十字分为四个区域，随机一处区域被填满橙色染色玻璃。最多触发 4 次。|

### 道具
道具也会在大厅展示。

|道具列表|描述|
|-|-|
|物品堆叠|大部分无耐久物品最大堆叠个数均修改为 64。|
|下界合金锭|可直接用于合成下界合金制的物品。|
|刷怪蛋|苦力怕刷怪蛋：均为自燃苦力怕。狼，猫＆鹦鹉：都是驯服的。部分生物拥有更多变种。弓/弩：能发射刷怪蛋并生成。部分刷怪蛋可在下方禁用。|
|玩家的头|玩家死亡会掉落头颅。|
|附魔书|按 [右键] 给副手物品附魔。|
|时间控制器|以下效果中随机触发其一：1. 冻结场上所有 NPC 30 秒。（可叠加）2. 增加 1/4 游戏天。3. 昼夜流转冻结/解冻。4. 修改昼夜流转倍率。|
|挖掘一切|能挖掘生存模式下的所有可挖掘方块。|
|击退棒|击退 V|
|急救平台|在脚下生成一层黏液块平台。|
|折跃珍珠|沿指针方向瞬移 20 格，无视方块阻挡。|
|鞘翅|穿着任意胸甲，手持鞘翅并潜行，胸甲激活滑翔效果。若成功激活，将获得随机的烟花火箭。|
|死亡笔记|被写入名字的玩家有概率在 40 秒后获得不可避免的死亡。需保证主手使用、正文为某一玩家名、书名为“DEATH NOTE”。初始/最低概率为 50%，每次使用将减去 100%。以下物品食用后将增加概率：苹果 : 金苹果 : 附魔金苹果 = 10% : 20% : 50%|
|无敌星|使用后无敌 15 秒。|
|可随处放置的末地水晶| \ |
|秒人斧|1 点耐久，10 亿伤害。|
|传送卷轴|以下效果中随机触发其一：1. 传送至出生点。2. 传送至任意玩家位置。3. 传送至地面中心点。|
|可发射的火球|按 [右键] 来发射。|
|可发射的末影龙火球|按 [右键] 来发射。|
|湮灭爆弹|湮灭目标区域 9×9×9 范围的所有方块。|
|大盗鬼手|夺取指针指向玩家的物品栏内的一格物品。|
|信标|主手持信标，副手持玩家的头并潜行，能使对应玩家复活并加入队伍。|
|战利品箱|来自原版 MC 的随机战利品，一个顶俩！|
|快速防御塔|放下后会自动快速建造一座防御塔。|
|TNT|自燃TNT＆可投掷的TNT：3 秒后爆炸。|
|囚笼|用两层玻璃把玩家包裹起来。|
|虚空护符|在落入下虚空时把你送回来。|
|重力装置|永久地颠倒自己的重力方向。|
|当个创世神|获得 3 秒创造模式。处于创造模式时，此道具会被清除。不建议使用已保存的快捷栏。|

### 命令
可以给管理员用。

|命令列表|描述|
|-|-|
|`/function jkpof:init`|重置/初始化整个地图。|
|`/function jkpof:test/_start`|以测试模式开启游戏（单人亦可），但无法正常结束。|
|`/function jkpof:test/_stop`|强制结束当前游戏。|
|`/function jkpof:test/creative`|游戏中切换为创造模式。|
|`/function jkpof:test/give`|所有人清空背包，获得一堆随机道具，但会导致物品给予延后。|
|`/function jkpof:test/next_event`|直接触发当前事件。|

## zh_tw

### 目錄
1. [介紹](#介紹)

2. [設定](#設定)

3. [事件](#事件_)

4. [道具](#道具_)

5. [指令](#指令)

### 介紹
開場玩家重生在每根柱子的頂端，每隔一段時間獲得隨機物品，最終目標是活到最後。
- 若遊戲模式為**幸運之釣**，則需要透過釣魚獲取物品。

本地圖支援 2~12 人/隊 遊玩，若開啟隊伍模式，理論上人數不限。

如何開始：玩家站在**淺綠色混凝土**或**羊毛**上方等待即可。

伺服器使用：在 `server.properties` 檔案中調整 `spawn-protection=0`。

### 設定
所有設定都在大廳操作。

|設定項目大類|設定項目小類|說明|
|-|-|-|
|**隨機物品給予**|分配模式|玩家獲得的物品是否相同|
||數量|給予的物品個數|
||間隔秒數|每次獲得物品的間隔|
||道具獲取機率|選項包含 *預設/1%/2%/3%/4%/5%*|
|**柱子**|種類|包含隨機，會被**地圖**影響|
||高度|越大則頂部離地面越遠|
||間距|越大則離其他柱子越遠|
||中心柱子|選項包含 *已停用/1×1/3×3*（預設 *已停用*）|
|**地面**|種類|包含隨機，會被**地圖**影響|
||半徑|越大則地面越寬|
||層數|越大則地面越厚|
||形狀|選項包含 *●/■*（預設 *●*）|
|**雜項**|自然回血|玩家是否可吃普通食物回血|
||時間|選擇白天黑夜及晝夜交替|
||夜視|玩家是否獲得夜視效果|
||進度展示|可避免其他玩家知曉你是否獲得某物品|
||列表生命值|可關閉顯示|
||定位條|展示經驗條上的玩家位置|
||動作欄倒數計時|可關閉顯示|
||事件進度條|可關閉顯示|
||**預設集**|設定項目的預設|
|**地圖**| \ |包含隨機，將影響柱子和地面，開場時會顯示名稱，亦可自訂|
|**特殊規則**|顛倒模式|玩家初始獲得「重力裝置」* 2，柱子將在地面下方生成，部分事件會被影響。|
||雙倍生命值| \ |
||初始工具|玩家初始獲得「挖掘一切」* 1。|
||獎勵箱|玩家初始獲得「戰利品箱」* 1。|
||零摩擦彈性碰撞試驗場|所有玩家和生物都沒有摩擦力，碰撞均為彈性碰撞，且沒有摔落傷害。|
||重生點保護|玩家初始被迷你版「牢籠」保護。|

以下設定在「遊戲」附近調整。

|設定項目|說明|
|-|-|
|**柱子數**|用於設定遊玩人數或隊伍數，選項包含 *自動/2/../12*|
|**隊伍模式**|柱子數量不為「自動」時才可啟用，有自選與隨機分配，預設停用|

### 事件_
事件會在大廳展示，同時玩家可以選擇是否啟用。

|事件列表|說明|
|-|-|
|清理垃圾/幸運之帚（系統事件）|系統每 2 分鐘清理一次掉落物。若有玩家死亡，下次清理時間增加 30 秒。|
|觀眾投票/幸運之票（觀眾事件）|觀眾可投票選擇下一個玩家事件。事件初始觸發冷卻為 30 秒時開啟投票。|
|邊界收縮|邊界收縮方向：→← + ↓。最多觸發 3 次。|
|無事發生|無事發生也是一種事件，開場時必出。|
|萬箭齊發|所有玩家頭上將不斷生成箭矢。|
|熔岩地板|所有玩家腳下的方塊會逐漸變成熔岩。黃色羊毛→橙色羊毛→紅色羊毛→熔岩|
|雷霆之劫|給予隨機玩家一發閃電電流，同時隨機附魔背包內某一格欄位。|
|月球漫步|所有玩家獲得 跳躍提升 + 緩降 效果。|
|飛雞來襲|隨機選擇 2 名玩家連成水平投影直線，在限高屏障點生成一隻雞，其在沿此直線飛行途中會定時投放點燃的 TNT。|
|連鎖換位|所有玩家可能隨機交換位置，也可能不換。|
|道具補給|接下來的 3 次給予物品將隨機觸發以下情況：1. 均有 60% 機率為道具。(80%) 2. 額外附贈隨機附魔書。(10%) 3. 額外附贈隨機藥水。(10%)|
|天地封鎖|每位玩家上下層級鋪滿屏障。|
|隱形塗層|所有實體隱形，玩家背包物品也不可見。|
|背叛之時|隨機選中一名玩家轉為全員敵對狀態，其餘玩家結成同一隊伍。效果持續至下個事件觸發時重設。|
|五谷豐登|殘血玩家恢復滿血，滿血玩家獲得一次隨機道具抽取。|
|鋼鐵洪流|天上隨機掉落鐵質方塊和生物。|
|吸星大法|玩家附近的掉落物會被自動吸附。|
|小孩模式|玩家大小變為原來的 1/2。效果持續至下個事件觸發時重設。|
|觸則生變|玩家接觸的方塊（不包括水＆熔岩）變為隨機方塊。效果持續至下個事件觸發時重設。|
|萬物歸零|殺死場上所有非玩家生物（NPC）。|
|世界核平|將地圖按十字分為四個區域，隨機一處區域方塊及實體被徹底抹除。最多觸發 4 次。|

#### 事件+
事件+是原版事件的變種。

|事件列表|描述|
|-|-|
|萬藥齊發|所有玩家頭上將不斷生成藥水箭。|
|粉雪地板|所有玩家腳下的方塊會逐漸變成粉雪。黃色羊毛→橙色羊毛→紅色羊毛→粉雪|
|雷霆萬劫|給予至多 99 名隨機玩家一發閃電電流，同時隨機附魔背包內某一格欄位。|
|失重漫步|所有玩家獲得更強的 跳躍提升 + 緩降 效果。|
|雞飛蛋打|隨機選擇 2 名玩家連成水平投影直線，在限高屏障點生成一隻雞，其在沿此直線飛行途中會定時投放湮滅爆彈。|
|消影現影|所有玩家和生物隨機交換位置，也可能不換。|
|道具空投|接下來的 3 次道具空投將隨機觸發以下情況：1. 任意道具。(80%) 2. 隨機附魔書。(10%) 3. 隨機藥水。(10%)|
|天羅地網|每位玩家橫向四周鋪滿屏障。|
|螢光塗層|所有實體發光。|
|臥底之時|隨機一名玩家成為臥底，其身份不可見。效果持續至下個事件觸發時重設。|
|雪上加霜|殘血玩家失去一件道具，滿血玩家受到 6 點傷害。|
|銅器時代|天上隨機掉落銅質方塊和生物。|
|斥星大法|玩家附近的掉落物會被自動排斥。|
|巨細無常|玩家尺寸變為原來的 50%~125%。效果持續至下個事件觸發時重設。|
|範圍生變|玩家接觸的更大範圍方塊（不包括水＆熔岩）變為隨機方塊。效果持續至下個事件觸發時重設。|
|鏡像軍團|複製場上所有非玩家生物（NPC）。|
|琥珀標本|將地圖按十字分為四個區域，隨機一處區域被填滿橙色染色玻璃。最多觸發 4 次。|

### 道具_
道具也會在大廳展示。

|道具列表|說明|
|-|-|
|物品堆疊|大部分無耐久物品最大堆疊個數均修改為 64。|
|獄髓錠|可直接用於合成獄髓物品。|
|生怪蛋|苦力怕生怪蛋：均為自燃苦力怕。狼，貓＆鸚鵡：都是馴服的。部分生物擁有更多變種。弓/弩：能發射生怪蛋並生成。部分生怪蛋可在下方禁止。|
|玩家頭顱|玩家死亡會掉落頭顱。|
|附魔書|按 [右鍵] 給副手物品附魔。|
|時間控制器|以下效果中隨機觸發其一：1. 凍結場上所有 NPC 30 秒。（可疊加）2. 增加 1/4 遊戲天。3. 晝夜流轉凍結/解凍。4. 修改晝夜流轉倍率。|
|挖掘一切|能挖掘生存模式下的所有可挖掘方塊。|
|擊退棒|擊退 V|
|急救平台|在腳下生成一層史萊姆方塊平台。|
|折躍珍珠|沿準星方向瞬移 20 格，無視方塊阻擋。|
|鞘翅|穿著任意胸甲，手持鞘翅並潛行，胸甲啟動滑翔效果。若成功啟動，將獲得隨機的煙火。|
|死亡筆記本|被寫入名字的玩家有機率在 40 秒後獲得不可避免的死亡。需保證主手使用、正文為一位玩家名稱、書名為「DEATH NOTE」。初始/最低機率為 50%，每次使用將減去 100%。以下物品食用後將增加機率：蘋果 : 金蘋果 : 附魔金蘋果 = 10% : 20% : 50%|
|無敵星|使用後無敵 15 秒。|
|可隨處放置的終界水晶| \ |
|秒人斧|1 點耐久，10 億傷害。|
|傳送卷軸|以下效果中隨機觸發其一：1. 傳送至出生點。2. 傳送至任意玩家位置。3. 傳送至地面中心點。|
|可發射的火球|按 [右鍵] 來發射。|
|可發射的龍炎彈|按 [右鍵] 來發射。|
|湮滅爆彈|湮滅目標區域 9×9×9 範圍的所有方塊。|
|大盜鬼手|奪取準星指向的玩家物品欄內的一格物品。|
|烽火台|主手持烽火台，副手持玩家頭顱並潛行，能使對應玩家復活並加入隊伍。|
|戰利品箱|來自原版 MC 的隨機戰利品，物超所值！|
|快速防禦塔|放下後會自動快速建造一座防禦塔。|
|TNT|自燃TNT＆可投擲的TNT：3 秒後爆炸。|
|牢籠|用兩層玻璃把玩家包裹起來。|
|虛空護符|在落入下虛空時把你送回來。|
|重力裝置|永久地顛倒自己的重力方向。|
|當個創世神|獲得 3 秒創造模式。處於創造模式時，此道具會被清除。不建議使用已儲存的快捷欄。|

### 指令
可以給管理員用。

|指令清單|描述|
|-|-|
|`/function jkpof:init`|重設/初始化整個地圖。|
|`/function jkpof:test/_start`|以測試模式開啟遊戲（單人亦可），但無法正常結束。|
|`/function jkpof:test/_stop`|強制結束目前遊戲。|
|`/function jkpof:test/creative`|遊戲中切換為創造模式。|
|`/function jkpof:test/give`|所有人清空背包，獲得一堆隨機道具，但會導致物品給予延後。|
|`/function jkpof:test/next_event`|直接觸發目前事件。|

## en_us
### Contents
1. [Info](#Info)

2. [Settings](#Settings)

3. [Events](#Events)

4. [Items](#Items)

5. [Commands](#Commands)

### Info
Players spawn on top of pillars at the beginning, receive random items at regular intervals, their goal is to be the last player surviving.
- If the game mode is **Fishing of Fortune**, players need to fish to receive items.

This map supports 2~12 players/teams. If Team Mode is on, player count has no limitation (in theory).

How to start: players need to stand on **Lime Concrete** or **Any Color Wool** and wait.

Server use: In the `server.properties` file, set `spawn-protection=0`.

### Settings
All settings can be configured in the lobby.

|Major Settings|Minor Settings|Description|
|-|-|-|
|**Random Item Give**|Distribution Mode|Whether players receive the same items|
||Count|Number of items given|
||Interval Seconds|Time between items given|
||Prop Chance|Including the options of *Default/1%/2%/3%/4%/5%*|
|**Pillars**|Type|Includes Random; affected by the **Map Theme** setting|
||Height|Higher value = top farther from the ground|
||Distance|Higher value = farther from other pillars|
||Center Pillar|Including the options of *Disabled/1×1/3×3* (Default: *Disabled*)|
|**Ground**|Type|Includes Random; affected by the **Map Theme** setting|
||Radius|Higher value = wider ground|
||Floor Count|Higher value = thicker ground|
||Shape|Including the options of *●/■* (Default: *●*)|
|**Others**|Natural Regeneration|Whether players can regenerate health by eating common food|
||Time|Select day or night, and day-night cycle|
||Night Vision|Whether players receive the Night Vision effect|
||Show Advancements|Prevents other players from knowing if you've received specific items|
||List Health|Can toggle its display|
||Locator Bar|Whether to display player positions on the experience bar|
||Action Bar Countdown|Can toggle its display|
||Event Progress Bar|Can toggle its display|
||**Presets**|Settings' presets|
|**Map Theme**| \ |Includes Random; affects Pillars & Ground; if enabled, the theme name will be displayed at the beginning, can also be customized|
|**Special Rules**|Upside Down Mode|Players get "Gravity Device"*2 on spawn, the pillars are under the ground, some events will be influenced.|
||Double Health| \ |
||Init Tool|Players get "Mine Everything"*1 on spawn.|
||Bonus Chest|Players get "Loot Chest"*1 on spawn.|
||Zero-Friction Elastic Collision Field|All players & mobs have no friction, all collisions are perfectly elastic, and there is no fall damage.|
||Spawn Protection|Players start protected by a mini "Cage".|

Following settings can be adjusted near the "Play" area.

|Settings|Description|
|-|-|
|**Pillar Count**|The number of players or teams, including the options of *Auto/2/../12*|
|**Team Mode**|Can be enabled only if the Pillar Count is not "Auto"|

### Events
Events are displayed in the lobby, and players can toggle their activation status.

|Events|Description|
|-|-|
|Clear Trash / BOF (System Event)|The system clears dropped items every 2m. If a player dies, the next cleanup time will be delayed by 30s.|
|Spectators' Vote / VOF (Spectator Event)|Spectators can vote for the next player event. Voting opens when the initial event cooldown is 30 seconds.|
|Border Shrink|Border shrink direction: →← + ↓. Max triggers 3 times.|
|Nothing Happens|Nothing Happens is also an event, and it will definitely be triggered at the beginning.|
|Arrow Rain|The Arrow will be continuously summoned above all players' heads.|
|Lava Floor|Blocks beneath all players' feet will gradually transform into Lava. Yellow Wool→Orange Wool→Red Wool→Lava|
|Lightning Strike|A random player will be struck by a Lightning Bolt, and a random slot in their inventory will receive a random enchantment.|
|Moon Walk|All players will receive Jump Boost + Slow Falling effects.|
|Bomb Chicken|Randomly select 2 players to form a horizontal projection line, then summon a Chicken at height-limit barrier. As it flies along this line, it will drop Primed TNT at regular intervals.|
|Chain Swap|All players randomly swap positions, or not.|
|Prop Supply|The next 3 items players receive will be randomly chosen from the following: 1. 60% chance of being props. (80%) 2. Plus a random Enchanted Book. (10%) 3. Plus a random Potion. (10%)|
|Vertical Lock|Fill the layers above and below each player with Barrier.|
|Invisible Coating|All entities & inventory items are invisible.|
|Betrayal Hour|One random player becomes fully hostile to all others, while the remaining players are auto-allied. Status resets on the next event.|
|Bountiful Harvest|Injured players heal to full, healthy players draw a random prop.|
|Iron Torrent|Iron-made blocks and mobs fall from the sky.|
|Loot Magnet|Nearby dropped items are attracted to players.|
|Kid Mode|Set players' Scale to 1/2. Status resets on the next event.|
|Touch Shuffle|Blocks (not including Water & Lava) players touch turn into random ones. Status resets on the next event.|
|The Purge|Kill all Non-Player Creatures (NPCs) on the field.|
|Nuclear Peace|Split the map into 4 quadrants, randomly erase 1 of them. Max triggers 4 times.|

#### Event+
Event+ are variants of the original events.

|Events|Description|
|-|-|
|Tipped Rain|The Tipped Arrow will be continuously summoned above all players' heads.|
|Snow Floor|Blocks beneath all players' feet will gradually transform into Powder Snow. Yellow Wool→Orange Wool→Red Wool→Powder Snow|
|Thunder Doom|Max of 99 random players will be struck by a Lightning Bolt, and a random slot in their inventory will receive a random enchantment.|
|Weightless Walk|All players will receive stronger Jump Boost + No Fall Damage effects.|
|Null Chicken|Randomly select 2 players to form a horizontal projection line, then summon a Chicken at height-limit barrier. As it flies along this line, it will drop Null Bomb at regular intervals.|
|Universal Swap|All players & mobs randomly swap positions, or not.|
|Prop Drop|The next 3 prop drops will be randomly chosen from the following: 1. Any Prop. (80%) 2. A random Enchanted Book. (10%) 3. A random Potion. (10%)|
|Horizontal Shield|Fill the horizontal surroundings of each player with Barrier.|
|Glowing Coating|All entities are glowing.|
|Mole Hour|One random player becomes a hidden mole, their identity is invisible. Status resets on the next event.|
|Even Worse|Injured players lose one prop, healthy players take 6 damage.|
|Copper Age|Copper-made blocks and mobs fall from the sky.|
|Loot Repel|Nearby dropped items are repelled from players.|
|Scale Roulette|Set players' Scale to 50%~125%. Status resets on the next event.|
|Range Shuffle|Blocks in a wider area (not including Water & Lava) players touch turn into random ones. Status resets on the next event.|
|Mirror Legion|Clone all Non-Player Creatures (NPCs) on the field.|
|Amber Specimen|Split the map into 4 quadrants, randomly fill 1 of them with Orange Stained Glass. Max triggers 4 times.|

### Items
Items are also displayed in the lobby.

|Items|Description|
|-|-|
|Item Stack|Most non-durable items have a maximum stack size of 64.|
|Netherite Ingot|Can be directly used to craft Netherite things.|
|Spawn Egg|Creeper Spawn Egg: spawns a Self-Igniting Creeper. Wolf, Cat & Parrot: they are tamed. Some mobs have more variants. Bow/Crossbow: Can shoot spawn eggs then summon them. Some of them can be banned below.|
|Player Head|Players drop their own heads upon death.|
|Enchanted Book|Press [Right Button] to enchant offhand item.|
|Time Controller|Randomly trigger one of the following effects: 1. Freeze all NPCs on the field for 30s. (Stackable) 2. Skip 1/4 game day. 3. Freeze / Unfreeze the day-night cycle. 4. Change the day-night cycle rate.|
|Mine Everything|Mines any mineable block in Survival Mode.|
|Knockback Stick|Knockback V|
|Aid Platform|Place a Slime Block platform under your feet.|
|Warp Pearl|Teleport 20 blocks forward, passing through blocks.|
|Elytra|Wear any chestplate, hold Elytra & sneak: chestplate grants glide. If attached, grant a random Firework Rocket.|
|Death Note|The player whose name is written in this book has a chance of getting inevitable death in 40 seconds. When using, ensure it's in your mainhand; the content is one player's name and the book title is "DEATH NOTE". The initial/minimum probability is 50%; each use subtracts 100%. Consuming any of the following items will increase this probability: Apple : Golden Apple : Enchanted Golden Apple = 10% : 20% : 50%|
|Super Star|Invulnerable for 15s.|
|Place-Anywhere End Crystal| \ |
|One-Hit Axe|1 Durability · 1B Damage|
|Teleport Scroll|Randomly trigger one of the following effects: 1. Teleport to spawn point. 2. Teleport to a random player's location. 3. Teleport to the center of the ground.|
|Shootable Fireball|Press [Right Button] to shoot.|
|Shootable Dragon Fireball|Press [Right Button] to shoot.|
|Null Bomb|Erases all blocks in a 9×9×9 area.|
|Arch-Thief's Spectral Hand|Steal one inventory slot item from the pointed player.|
|Beacon|Mainhand: Beacon + Offhand: Player Head + Sneak = Respawn & Join Team.|
|Loot Chest|Random loot from vanilla Minecraft, which is doubled!|
|Quick Defense Tower|It will build a tower soon after you place it.|
|TNT|Self-Igniting TNT & Throwable TNT: Explode in 3 seconds.|
|Cage|Surrounds the player with two layers of Glass.|
|Void Charm|When you fall into the lower void, you are sent back.|
|Gravity Device|Permanently reverse your gravity.|
|Creatived!|Gain Creative Mode for 3s. This prop will be cleared in Creative Mode. It's not recommended to use Saved Hotbars.|

### Commands
All commands below are for admins only.

|Commands|Description|
|-|-|
|`/function jkpof:init`|Reset/Initialize the entire map.|
|`/function jkpof:test/_start`|Force start the game with test mode (single player is fine), cannot end normally.|
|`/function jkpof:test/_stop`|Force stop the current game.|
|`/function jkpof:test/creative`|Switch to Creative Mode in-game.|
|`/function jkpof:test/give`|Clear all players' inventory and grant random props; make item receive delay.|
|`/function jkpof:test/next_event`|Trigger the current event.|

## By JK137
https://github.com/JesKi13567/Pillars-of-Fortune
