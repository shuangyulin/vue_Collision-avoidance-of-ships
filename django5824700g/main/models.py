#coding:utf-8
from django.db import models

from .model import BaseModel

from datetime import datetime



class chuanyuan(BaseModel):
    __doc__ = u'''chuanyuan'''
    __tablename__ = 'chuanyuan'

    __loginUser__='zhanghao'


    __authTables__={}
    __authPeople__='是'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __loginUserColumn__='zhanghao'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否'#表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    zhanghao=models.CharField ( max_length=255,null=False,unique=True, verbose_name='账号' )
    mima=models.CharField ( max_length=255,null=False, unique=False, verbose_name='密码' )
    xingming=models.CharField ( max_length=255, null=True, unique=False, verbose_name='姓名' )
    xingbie=models.CharField ( max_length=255, null=True, unique=False, verbose_name='性别' )
    shouji=models.CharField ( max_length=255,null=False, unique=False, verbose_name='手机' )
    touxiang=models.TextField   (  null=True, unique=False, verbose_name='头像' )
    '''
    zhanghao=VARCHAR
    mima=VARCHAR
    xingming=VARCHAR
    xingbie=VARCHAR
    shouji=VARCHAR
    touxiang=Text
    '''
    class Meta:
        db_table = 'chuanyuan'
        verbose_name = verbose_name_plural = '船员'
class chuanboxinxi(BaseModel):
    __doc__ = u'''chuanboxinxi'''
    __tablename__ = 'chuanboxinxi'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='是'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否'#表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    chuanbobianhao=models.CharField ( max_length=255, null=True,unique=True, verbose_name='船舶编号' )
    chuanbomingcheng=models.CharField ( max_length=255, null=True, unique=False, verbose_name='船舶名称' )
    chuanbotupian=models.TextField   (  null=True, unique=False, verbose_name='船舶图片' )
    chuanboxiangqing=models.TextField   (  null=True, unique=False, verbose_name='船舶详情' )
    zhuangzaishuliang=models.IntegerField  (  null=True, unique=False, verbose_name='装载数量' )
    dengjishijian=models.CharField ( max_length=255, null=True, unique=False, verbose_name='登记时间' )
    longitude=models.FloatField   (  null=True, unique=False, verbose_name='经度' )
    latitude=models.FloatField   (  null=True, unique=False, verbose_name='纬度' )
    fulladdress=models.CharField ( max_length=255, null=True, unique=False, verbose_name='地址' )
    '''
    chuanbobianhao=VARCHAR
    chuanbomingcheng=VARCHAR
    chuanbotupian=Text
    chuanboxiangqing=Text
    zhuangzaishuliang=Integer
    dengjishijian=VARCHAR
    longitude=Float
    latitude=Float
    fulladdress=VARCHAR
    '''
    class Meta:
        db_table = 'chuanboxinxi'
        verbose_name = verbose_name_plural = '船舶信息'
class chuhangjilu(BaseModel):
    __doc__ = u'''chuhangjilu'''
    __tablename__ = 'chuhangjilu'



    __authTables__={'zhanghao':'chuanyuan',}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否'#表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    chuanbobianhao=models.CharField ( max_length=255, null=True, unique=False, verbose_name='船舶编号' )
    chuanbomingcheng=models.CharField ( max_length=255, null=True, unique=False, verbose_name='船舶名称' )
    chuanbotupian=models.TextField   (  null=True, unique=False, verbose_name='船舶图片' )
    chuhangshijian=models.DateTimeField  ( null=False, unique=False, verbose_name='出航时间' )
    chuhangxiangqing=models.TextField   ( null=False, unique=False, verbose_name='出航详情' )
    zhanghao=models.CharField ( max_length=255, null=True, unique=False, verbose_name='账号' )
    xingming=models.CharField ( max_length=255, null=True, unique=False, verbose_name='姓名' )
    longitude=models.FloatField   (  null=True, unique=False, verbose_name='经度' )
    latitude=models.FloatField   (  null=True, unique=False, verbose_name='纬度' )
    fulladdress=models.CharField ( max_length=255, null=True, unique=False, verbose_name='地址' )
    '''
    chuanbobianhao=VARCHAR
    chuanbomingcheng=VARCHAR
    chuanbotupian=Text
    chuhangshijian=DateTime
    chuhangxiangqing=Text
    zhanghao=VARCHAR
    xingming=VARCHAR
    longitude=Float
    latitude=Float
    fulladdress=VARCHAR
    '''
    class Meta:
        db_table = 'chuhangjilu'
        verbose_name = verbose_name_plural = '出航记录'
class guijifenxi(BaseModel):
    __doc__ = u'''guijifenxi'''
    __tablename__ = 'guijifenxi'



    __authTables__={'zhanghao':'chuanyuan',}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否'#表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    chuanbobianhao=models.CharField ( max_length=255, null=True, unique=False, verbose_name='船舶编号' )
    chuanbomingcheng=models.CharField ( max_length=255, null=True, unique=False, verbose_name='船舶名称' )
    zhoubianhuanjing=models.TextField   (  null=True, unique=False, verbose_name='周边环境' )
    dingweishijian=models.DateTimeField  (  null=True, unique=False, verbose_name='定位时间' )
    zhanghao=models.CharField ( max_length=255, null=True, unique=False, verbose_name='账号' )
    xingming=models.CharField ( max_length=255, null=True, unique=False, verbose_name='姓名' )
    longitude=models.FloatField   (  null=True, unique=False, verbose_name='经度' )
    latitude=models.FloatField   (  null=True, unique=False, verbose_name='纬度' )
    fulladdress=models.CharField ( max_length=255, null=True, unique=False, verbose_name='地址' )
    '''
    chuanbobianhao=VARCHAR
    chuanbomingcheng=VARCHAR
    zhoubianhuanjing=Text
    dingweishijian=DateTime
    zhanghao=VARCHAR
    xingming=VARCHAR
    longitude=Float
    latitude=Float
    fulladdress=VARCHAR
    '''
    class Meta:
        db_table = 'guijifenxi'
        verbose_name = verbose_name_plural = '轨迹分析'
class yujingxinxi(BaseModel):
    __doc__ = u'''yujingxinxi'''
    __tablename__ = 'yujingxinxi'



    __authTables__={'zhanghao':'chuanyuan',}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否'#表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    chuanbobianhao=models.CharField ( max_length=255, null=True, unique=False, verbose_name='船舶编号' )
    chuanbomingcheng=models.CharField ( max_length=255, null=True, unique=False, verbose_name='船舶名称' )
    yujingtupian=models.TextField   (  null=True, unique=False, verbose_name='预警图片' )
    fengxiandengji=models.CharField ( max_length=255, null=True, unique=False, verbose_name='风险等级' )
    fengxianpinggu=models.CharField ( max_length=255, null=True, unique=False, verbose_name='风险评估' )
    yujingneirong=models.TextField   (  null=True, unique=False, verbose_name='预警内容' )
    yujingshijian=models.DateTimeField  (  null=True, unique=False, verbose_name='预警时间' )
    zhanghao=models.CharField ( max_length=255, null=True, unique=False, verbose_name='账号' )
    xingming=models.CharField ( max_length=255, null=True, unique=False, verbose_name='姓名' )
    longitude=models.FloatField   (  null=True, unique=False, verbose_name='经度' )
    latitude=models.FloatField   (  null=True, unique=False, verbose_name='纬度' )
    fulladdress=models.CharField ( max_length=255, null=True, unique=False, verbose_name='地址' )
    '''
    chuanbobianhao=VARCHAR
    chuanbomingcheng=VARCHAR
    yujingtupian=Text
    fengxiandengji=VARCHAR
    fengxianpinggu=VARCHAR
    yujingneirong=Text
    yujingshijian=DateTime
    zhanghao=VARCHAR
    xingming=VARCHAR
    longitude=Float
    latitude=Float
    fulladdress=VARCHAR
    '''
    class Meta:
        db_table = 'yujingxinxi'
        verbose_name = verbose_name_plural = '预警信息'
