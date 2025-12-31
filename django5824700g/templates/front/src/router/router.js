import VueRouter from 'vue-router'
//引入组件
import Index from '../pages'
import Home from '../pages/home/home'
import Login from '../pages/login/login'
import Register from '../pages/register/register'
import Center from '../pages/center/center'
import payList from '../pages/pay'

import chuanyuanList from '../pages/chuanyuan/list'
import chuanyuanDetail from '../pages/chuanyuan/detail'
import chuanyuanAdd from '../pages/chuanyuan/add'
import chuanboxinxiList from '../pages/chuanboxinxi/list'
import chuanboxinxiDetail from '../pages/chuanboxinxi/detail'
import chuanboxinxiAdd from '../pages/chuanboxinxi/add'
import chuhangjiluList from '../pages/chuhangjilu/list'
import chuhangjiluDetail from '../pages/chuhangjilu/detail'
import chuhangjiluAdd from '../pages/chuhangjilu/add'
import guijifenxiList from '../pages/guijifenxi/list'
import guijifenxiDetail from '../pages/guijifenxi/detail'
import guijifenxiAdd from '../pages/guijifenxi/add'
import yujingxinxiList from '../pages/yujingxinxi/list'
import yujingxinxiDetail from '../pages/yujingxinxi/detail'
import yujingxinxiAdd from '../pages/yujingxinxi/add'

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}

//配置路由
export default new VueRouter({
	routes:[
		{
      path: '/',
      redirect: '/index/home'
    },
		{
			path: '/index',
			component: Index,
			children:[
				{
					path: 'home',
					component: Home
				},
				{
					path: 'center',
					component: Center,
				},
				{
					path: 'pay',
					component: payList,
				},
				{
					path: 'chuanyuan',
					component: chuanyuanList
				},
				{
					path: 'chuanyuanDetail',
					component: chuanyuanDetail
				},
				{
					path: 'chuanyuanAdd',
					component: chuanyuanAdd
				},
				{
					path: 'chuanboxinxi',
					component: chuanboxinxiList
				},
				{
					path: 'chuanboxinxiDetail',
					component: chuanboxinxiDetail
				},
				{
					path: 'chuanboxinxiAdd',
					component: chuanboxinxiAdd
				},
				{
					path: 'chuhangjilu',
					component: chuhangjiluList
				},
				{
					path: 'chuhangjiluDetail',
					component: chuhangjiluDetail
				},
				{
					path: 'chuhangjiluAdd',
					component: chuhangjiluAdd
				},
				{
					path: 'guijifenxi',
					component: guijifenxiList
				},
				{
					path: 'guijifenxiDetail',
					component: guijifenxiDetail
				},
				{
					path: 'guijifenxiAdd',
					component: guijifenxiAdd
				},
				{
					path: 'yujingxinxi',
					component: yujingxinxiList
				},
				{
					path: 'yujingxinxiDetail',
					component: yujingxinxiDetail
				},
				{
					path: 'yujingxinxiAdd',
					component: yujingxinxiAdd
				},
			]
		},
		{
			path: '/login',
			component: Login
		},
		{
			path: '/register',
			component: Register
		},
	]
})
