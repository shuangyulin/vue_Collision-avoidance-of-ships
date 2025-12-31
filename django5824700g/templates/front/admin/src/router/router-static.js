import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
Vue.use(VueRouter);
//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Login from '@/views/login'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'
	import chuanboxinxi from '@/views/modules/chuanboxinxi/list'
	import chuanyuan from '@/views/modules/chuanyuan/list'
	import guijifenxi from '@/views/modules/guijifenxi/list'
	import chuhangjilu from '@/views/modules/chuhangjilu/list'
	import yujingxinxi from '@/views/modules/yujingxinxi/list'
	import config from '@/views/modules/config/list'


//2.配置路由   注意：名字
export const routes = [{
	path: '/',
	name: '系统首页',
	component: Index,
	children: [{
		// 这里不设置值，是把main作为默认页面
		path: '/',
		name: '系统首页',
		component: Home,
		meta: {icon:'', title:'center', affix: true}
	}, {
		path: '/updatePassword',
		name: '修改密码',
		component: UpdatePassword,
		meta: {icon:'', title:'updatePassword'}
	}, {
		path: '/pay',
		name: '支付',
		component: pay,
		meta: {icon:'', title:'pay'}
	}, {
		path: '/center',
		name: '个人信息',
		component: center,
		meta: {icon:'', title:'center'}
	}
	,{
		path: '/chuanboxinxi',
		name: '船舶信息',
		component: chuanboxinxi
	}
	,{
		path: '/chuanyuan',
		name: '船员',
		component: chuanyuan
	}
	,{
		path: '/guijifenxi',
		name: '轨迹分析',
		component: guijifenxi
	}
	,{
		path: '/chuhangjilu',
		name: '出航记录',
		component: chuhangjilu
	}
	,{
		path: '/yujingxinxi',
		name: '预警信息',
		component: yujingxinxi
	}
	,{
		path: '/config',
		name: '轮播图管理',
		component: config
	}
	]
	},
	{
		path: '/login',
		name: 'login',
		component: Login,
		meta: {icon:'', title:'login'}
	},
	{
		path: '/register',
		name: 'register',
		component: register,
		meta: {icon:'', title:'register'}
	},
	{
		path: '*',
		component: NotFound
	}
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
	mode: 'hash',
	/*hash模式改为history*/
	routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}
export default router;
