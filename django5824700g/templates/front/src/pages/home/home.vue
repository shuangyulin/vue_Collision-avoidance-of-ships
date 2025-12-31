<template>
	<div class="home-preview">




		<!-- 特价商品 -->
		<div id="animate_listchuanboxinxi" class="lists animate__animated">
			<div class="list_title_box">
				<span class="list_title">船舶信息展示</span>
				<span class="list_subhead">{{'chuanboxinxi'.toUpperCase()}} SHOW</span>
			</div>
			<!-- 样式四 -->
			<div class="list list4 index-pv1">
				<div v-if="chuanboxinxiList.length>0" class="list-item animation-box" @click="toDetail('chuanboxinxiDetail', chuanboxinxiList[0])">
					<img v-if="preHttp(chuanboxinxiList[0].chuanbotupian)" :src="chuanboxinxiList[0].chuanbotupian.split(',')[0]" alt="" />
					<img v-else :src="baseUrl + (chuanboxinxiList[0].chuanbotupian?chuanboxinxiList[0].chuanbotupian.split(',')[0]:'')" alt="" />
					<div class="infoBox">
						<div class="name">{{chuanboxinxiList[0].chuanbobianhao}}</div>
						<div class="time_item">
							<span class="icon iconfont icon-shijian21"></span>
							<span class="label">发布时间：</span>
							<span class="text">{{chuanboxinxiList[0].addtime.split(' ')[0]}}</span>
						</div>
					</div>
				</div>
				<div class="list-body1">
					<div v-if="chuanboxinxiList.length>1" @click="toDetail('chuanboxinxiDetail', chuanboxinxiList[1])" class="list-item1 animation-box">
						<img v-if="preHttp(chuanboxinxiList[1].chuanbotupian)" :src="chuanboxinxiList[1].chuanbotupian.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (chuanboxinxiList[1].chuanbotupian?chuanboxinxiList[1].chuanbotupian.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{chuanboxinxiList[1].chuanbobianhao}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{chuanboxinxiList[1].addtime.split(' ')[0]}}</span>
							</div>
						</div>
					</div>
					<div v-if="chuanboxinxiList.length>2" @click="toDetail('chuanboxinxiDetail', chuanboxinxiList[2])" class="list-item2 animation-box">
						<img v-if="preHttp(chuanboxinxiList[2].chuanbotupian)" :src="chuanboxinxiList[2].chuanbotupian.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (chuanboxinxiList[2].chuanbotupian?chuanboxinxiList[2].chuanbotupian.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{chuanboxinxiList[2].chuanbobianhao}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{chuanboxinxiList[2].addtime.split(' ')[0]}}</span>
							</div>
						</div>
					</div>
				</div>
				<div class="list-body2">
					<div v-if="chuanboxinxiList.length>3" @click="toDetail('chuanboxinxiDetail', chuanboxinxiList[3])" class="list-item1 animation-box">
						<img v-if="preHttp(chuanboxinxiList[3].chuanbotupian)" :src="chuanboxinxiList[3].chuanbotupian.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (chuanboxinxiList[3].chuanbotupian?chuanboxinxiList[3].chuanbotupian.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{chuanboxinxiList[3].chuanbobianhao}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{chuanboxinxiList[3].addtime.split(' ')[0]}}</span>
							</div>
						</div>
					</div>
					<div v-if="chuanboxinxiList.length>4" @click="toDetail('chuanboxinxiDetail', chuanboxinxiList[4])" class="list-item2 animation-box">
						<img v-if="preHttp(chuanboxinxiList[4].chuanbotupian)" :src="chuanboxinxiList[4].chuanbotupian.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (chuanboxinxiList[4].chuanbotupian?chuanboxinxiList[4].chuanbotupian.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{chuanboxinxiList[4].chuanbobianhao}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{chuanboxinxiList[4].addtime.split(' ')[0]}}</span>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="moreBtn" @click="moreBtn('chuanboxinxi')">
				<span class="text">查看更多</span>
				<i class="icon iconfont icon-gengduo1"></i>
			</div>
	

		</div>
		<!-- 特价商品 -->
		<!-- 特价商品 -->
		<div id="animate_listchuhangjilu" class="lists animate__animated">
			<div class="list_title_box">
				<span class="list_title">出航记录展示</span>
				<span class="list_subhead">{{'chuhangjilu'.toUpperCase()}} SHOW</span>
			</div>
			<!-- 样式四 -->
			<div class="list list4 index-pv1">
				<div v-if="chuhangjiluList.length>0" class="list-item animation-box" @click="toDetail('chuhangjiluDetail', chuhangjiluList[0])">
					<img v-if="preHttp(chuhangjiluList[0].chuanbotupian)" :src="chuhangjiluList[0].chuanbotupian.split(',')[0]" alt="" />
					<img v-else :src="baseUrl + (chuhangjiluList[0].chuanbotupian?chuhangjiluList[0].chuanbotupian.split(',')[0]:'')" alt="" />
					<div class="infoBox">
						<div class="name">{{chuhangjiluList[0].chuanbomingcheng}}</div>
						<div class="time_item">
							<span class="icon iconfont icon-shijian21"></span>
							<span class="label">发布时间：</span>
							<span class="text">{{chuhangjiluList[0].addtime.split(' ')[0]}}</span>
						</div>
						<div class="publisher_item">
							<span class="icon iconfont icon-geren16"></span>
							<span class="label">发布人：</span>
							<span class="text">{{chuhangjiluList[0].zhanghao}}</span>
						</div>
					</div>
				</div>
				<div class="list-body1">
					<div v-if="chuhangjiluList.length>1" @click="toDetail('chuhangjiluDetail', chuhangjiluList[1])" class="list-item1 animation-box">
						<img v-if="preHttp(chuhangjiluList[1].chuanbotupian)" :src="chuhangjiluList[1].chuanbotupian.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (chuhangjiluList[1].chuanbotupian?chuhangjiluList[1].chuanbotupian.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{chuhangjiluList[1].chuanbomingcheng}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{chuhangjiluList[1].addtime.split(' ')[0]}}</span>
							</div>
							<div class="publisher_item">
								<span class="icon iconfont icon-geren16"></span>
								<span class="label">发布人：</span>
								<span class="text">{{chuhangjiluList[1].zhanghao}}</span>
							</div>
						</div>
					</div>
					<div v-if="chuhangjiluList.length>2" @click="toDetail('chuhangjiluDetail', chuhangjiluList[2])" class="list-item2 animation-box">
						<img v-if="preHttp(chuhangjiluList[2].chuanbotupian)" :src="chuhangjiluList[2].chuanbotupian.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (chuhangjiluList[2].chuanbotupian?chuhangjiluList[2].chuanbotupian.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{chuhangjiluList[2].chuanbomingcheng}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{chuhangjiluList[2].addtime.split(' ')[0]}}</span>
							</div>
							<div class="publisher_item">
								<span class="icon iconfont icon-geren16"></span>
								<span class="label">发布人：</span>
								<span class="text">{{chuhangjiluList[2].zhanghao}}</span>
							</div>
						</div>
					</div>
				</div>
				<div class="list-body2">
					<div v-if="chuhangjiluList.length>3" @click="toDetail('chuhangjiluDetail', chuhangjiluList[3])" class="list-item1 animation-box">
						<img v-if="preHttp(chuhangjiluList[3].chuanbotupian)" :src="chuhangjiluList[3].chuanbotupian.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (chuhangjiluList[3].chuanbotupian?chuhangjiluList[3].chuanbotupian.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{chuhangjiluList[3].chuanbomingcheng}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{chuhangjiluList[3].addtime.split(' ')[0]}}</span>
							</div>
							<div class="publisher_item">
								<span class="icon iconfont icon-geren16"></span>
								<span class="label">发布人：</span>
								<span class="text">{{chuhangjiluList[3].zhanghao}}</span>
							</div>
						</div>
					</div>
					<div v-if="chuhangjiluList.length>4" @click="toDetail('chuhangjiluDetail', chuhangjiluList[4])" class="list-item2 animation-box">
						<img v-if="preHttp(chuhangjiluList[4].chuanbotupian)" :src="chuhangjiluList[4].chuanbotupian.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (chuhangjiluList[4].chuanbotupian?chuhangjiluList[4].chuanbotupian.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{chuhangjiluList[4].chuanbomingcheng}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{chuhangjiluList[4].addtime.split(' ')[0]}}</span>
							</div>
							<div class="publisher_item">
								<span class="icon iconfont icon-geren16"></span>
								<span class="label">发布人：</span>
								<span class="text">{{chuhangjiluList[4].zhanghao}}</span>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="moreBtn" @click="moreBtn('chuhangjilu')">
				<span class="text">查看更多</span>
				<i class="icon iconfont icon-gengduo1"></i>
			</div>
	

		</div>
		<!-- 特价商品 -->
		<!-- 特价商品 -->
		<div id="animate_listguijifenxi" class="lists animate__animated">
			<div class="list_title_box">
				<span class="list_title">轨迹分析展示</span>
				<span class="list_subhead">{{'guijifenxi'.toUpperCase()}} SHOW</span>
			</div>
			<!-- 样式四 -->
			<div class="list list4 index-pv1">
				<div v-if="guijifenxiList.length>0" class="list-item animation-box" @click="toDetail('guijifenxiDetail', guijifenxiList[0])">
					<img v-if="preHttp(guijifenxiList[0].zhoubianhuanjing)" :src="guijifenxiList[0].zhoubianhuanjing.split(',')[0]" alt="" />
					<img v-else :src="baseUrl + (guijifenxiList[0].zhoubianhuanjing?guijifenxiList[0].zhoubianhuanjing.split(',')[0]:'')" alt="" />
					<div class="infoBox">
						<div class="name">{{guijifenxiList[0].chuanbomingcheng}}</div>
						<div class="time_item">
							<span class="icon iconfont icon-shijian21"></span>
							<span class="label">发布时间：</span>
							<span class="text">{{guijifenxiList[0].addtime.split(' ')[0]}}</span>
						</div>
						<div class="publisher_item">
							<span class="icon iconfont icon-geren16"></span>
							<span class="label">发布人：</span>
							<span class="text">{{guijifenxiList[0].zhanghao}}</span>
						</div>
					</div>
				</div>
				<div class="list-body1">
					<div v-if="guijifenxiList.length>1" @click="toDetail('guijifenxiDetail', guijifenxiList[1])" class="list-item1 animation-box">
						<img v-if="preHttp(guijifenxiList[1].zhoubianhuanjing)" :src="guijifenxiList[1].zhoubianhuanjing.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (guijifenxiList[1].zhoubianhuanjing?guijifenxiList[1].zhoubianhuanjing.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{guijifenxiList[1].chuanbomingcheng}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{guijifenxiList[1].addtime.split(' ')[0]}}</span>
							</div>
							<div class="publisher_item">
								<span class="icon iconfont icon-geren16"></span>
								<span class="label">发布人：</span>
								<span class="text">{{guijifenxiList[1].zhanghao}}</span>
							</div>
						</div>
					</div>
					<div v-if="guijifenxiList.length>2" @click="toDetail('guijifenxiDetail', guijifenxiList[2])" class="list-item2 animation-box">
						<img v-if="preHttp(guijifenxiList[2].zhoubianhuanjing)" :src="guijifenxiList[2].zhoubianhuanjing.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (guijifenxiList[2].zhoubianhuanjing?guijifenxiList[2].zhoubianhuanjing.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{guijifenxiList[2].chuanbomingcheng}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{guijifenxiList[2].addtime.split(' ')[0]}}</span>
							</div>
							<div class="publisher_item">
								<span class="icon iconfont icon-geren16"></span>
								<span class="label">发布人：</span>
								<span class="text">{{guijifenxiList[2].zhanghao}}</span>
							</div>
						</div>
					</div>
				</div>
				<div class="list-body2">
					<div v-if="guijifenxiList.length>3" @click="toDetail('guijifenxiDetail', guijifenxiList[3])" class="list-item1 animation-box">
						<img v-if="preHttp(guijifenxiList[3].zhoubianhuanjing)" :src="guijifenxiList[3].zhoubianhuanjing.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (guijifenxiList[3].zhoubianhuanjing?guijifenxiList[3].zhoubianhuanjing.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{guijifenxiList[3].chuanbomingcheng}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{guijifenxiList[3].addtime.split(' ')[0]}}</span>
							</div>
							<div class="publisher_item">
								<span class="icon iconfont icon-geren16"></span>
								<span class="label">发布人：</span>
								<span class="text">{{guijifenxiList[3].zhanghao}}</span>
							</div>
						</div>
					</div>
					<div v-if="guijifenxiList.length>4" @click="toDetail('guijifenxiDetail', guijifenxiList[4])" class="list-item2 animation-box">
						<img v-if="preHttp(guijifenxiList[4].zhoubianhuanjing)" :src="guijifenxiList[4].zhoubianhuanjing.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (guijifenxiList[4].zhoubianhuanjing?guijifenxiList[4].zhoubianhuanjing.split(',')[0]:'')" alt="" />
						<div class="infoBox">
							<div class="name">{{guijifenxiList[4].chuanbomingcheng}}</div>
							<div class="time_item">
								<span class="icon iconfont icon-shijian21"></span>
								<span class="label">发布时间：</span>
								<span class="text">{{guijifenxiList[4].addtime.split(' ')[0]}}</span>
							</div>
							<div class="publisher_item">
								<span class="icon iconfont icon-geren16"></span>
								<span class="label">发布人：</span>
								<span class="text">{{guijifenxiList[4].zhanghao}}</span>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="moreBtn" @click="moreBtn('guijifenxi')">
				<span class="text">查看更多</span>
				<i class="icon iconfont icon-gengduo1"></i>
			</div>
	

		</div>
		<!-- 特价商品 -->
	</div>
</template>

<script>
import 'animate.css'
import Swiper from "swiper";

	export default {
		//数据集合
		data() {
			return {
				baseUrl: '',
				newsList: [],

				chuanboxinxiList: [],
				chuhangjiluList: [],
				guijifenxiList: [],




			}
		},
		created() {
			this.baseUrl = this.$config.baseUrl;
			this.getList();
		},
		mounted() {
			window.addEventListener('scroll', this.handleScroll)
			setTimeout(()=>{
				this.handleScroll()
			},100)
			
			this.swiperChanges()
		},
		beforeDestroy() {
			window.removeEventListener('scroll', this.handleScroll)
		},
		//方法集合
		methods: {
			swiperChanges() {
				setTimeout(()=>{
				},750)
			},


			handleScroll() {
				let arr = [
					{id:'about',css:'animate__'},
					{id:'system',css:'animate__'},
					{id:'animate_listchuanboxinxi',css:'animate__'},
					{id:'animate_listchuhangjilu',css:'animate__'},
					{id:'animate_listguijifenxi',css:'animate__'},
				]
			
				for (let i in arr) {
					let doc = document.getElementById(arr[i].id)
					if (doc) {
						let top = doc.offsetTop
						let win_top = window.innerHeight + window.pageYOffset
						// console.log(top,win_top)
						if (win_top > top && doc.classList.value.indexOf(arr[i].css) < 0) {
							// console.log(doc)
							doc.classList.add(arr[i].css)
						}
					}
				}
			},
			preHttp(str) {
				return str && str.substr(0,4)=='http';
			},
			preHttp2(str) {
				return str && str.split(',w').length>1;
			},
			getList() {
				let autoSortUrl = "";
				let data = {}
			
				data = {
					page: 1,
					limit: 5,
				}

				this.$http.get('chuanboxinxi/list', {params: data}).then(res => {
					if (res.data.code == 0) {
						this.chuanboxinxiList = res.data.data.list;
					}
				});
				data = {
					page: 1,
					limit: 5,
				}

				this.$http.get('chuhangjilu/list', {params: data}).then(res => {
					if (res.data.code == 0) {
						this.chuhangjiluList = res.data.data.list;
					}
				});
				data = {
					page: 1,
					limit: 5,
				}

				this.$http.get('guijifenxi/list', {params: data}).then(res => {
					if (res.data.code == 0) {
						this.guijifenxiList = res.data.data.list;
					}
				});
			},
			toDetail(path, item) {
				this.$router.push({path: '/index/' + path, query: {id: item.id}});
			},
			moreBtn(path) {
				this.$router.push({path: '/index/' + path});
			}
		}
	}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.home-preview {
		margin: 0px auto;
		flex-direction: column;
		background: #fff;
		display: flex;
		width: 100%;
		.lists {
			padding: 50px 0 30px;
			margin: 0;
			background: url(http://codegen.caihongy.cn/20241203/5f686a285b314a98919fd47beaed1606.jpg) fixed  no-repeat center center / cover;
			width: 100%;
			position: relative;
			text-align: center;
			order: 4;
			.list_title_box {
				padding: 0 0 20px;
				margin: 0 0 30px;
				background: none;
				width: 100%;
				position: relative;
				text-align: center;
				.list_title {
					padding: 0 50px 30px;
					z-index: 999;
					color: #1b4955;
					background: url(http://codegen.caihongy.cn/20241203/0dcbd9e05e1b4ae5966c705ff6dc23b4.png) no-repeat center bottom;
					font-weight: 600;
					width: auto;
					font-size: 32px;
					position: inherit;
				}
				.list_subhead {
					margin: 0;
					color: #999;
					background: none;
					display: none;
					width: auto;
					font-size: 18px;
					line-height: 40px;
					text-align: center;
				}
			}
			.index-pv1 .animation-box {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
				z-index: initial;
			}
			
			.index-pv1 .animation-box:hover {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
				-webkit-perspective: 1000px;
				perspective: 1000px;
				transition: 0.3s;
				z-index: 1;
			}
			
			.index-pv1 .animation-box img {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			}
			
			.index-pv1 .animation-box img:hover {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
				-webkit-perspective: 1000px;
				perspective: 1000px;
				transition: 0.3s;
			}
			.list4 {
				padding: 0;
				margin: 0 auto;
				color: #fff;
				background: none;
				display: flex;
				width: 1200px;
				font-size: 14px;
				flex-wrap: wrap;
				text-align: left;
				height: auto;
				.list-item {
					cursor: pointer;
					margin: 0 0px 0 0;
					width: calc(44% - 0px);
					position: relative;
					float: left;
					height: 600px;
					order: 2;
					img {
						object-fit: cover;
						width: 100%;
						float: left;
						height: 100%;
					}
					.infoBox {
						padding: 10px 0;
						left: 0;
						bottom: 0;
						background: rgba(0,0,0,.3);
						width: 100%;
						position: absolute;
						.name {
							padding: 0 10px;
							overflow: hidden;
							color: #fff;
							white-space: nowrap;
							width: 100%;
							font-size: 14px;
							line-height: 24px;
							text-overflow: ellipsis;
						}
						.price {
							padding: 0 10px;
							color: #ff2424;
							font-size: 16px;
							line-height: 30px;
						}
						.time_item {
							padding: 0 10px;
							display: inline-block;
							.icon {
								margin: 0 2px 0 0;
								color: inherit;
								display: none;
								font-size: inherit;
								line-height: 1.5;
							}
							.label {
								color: inherit;
								font-size: inherit;
								line-height: 1.5;
							}
							.text {
								color: inherit;
								font-size: inherit;
								line-height: 1.5;
							}
						}
						.publisher_item {
							padding: 0 10px;
							display: inline-block;
							.icon {
								margin: 0 2px 0 0;
								color: inherit;
								display: none;
								font-size: inherit;
								line-height: 1.5;
							}
							.label {
								color: inherit;
								font-size: inherit;
								line-height: 1.5;
							}
							.text {
								color: inherit;
								font-size: inherit;
								line-height: 1.5;
							}
						}
						.like_item {
							padding: 0 10px;
							display: inline-block;
							.icon {
								margin: 0 2px 0 0;
								color: inherit;
								display: none;
								font-size: inherit;
								line-height: 1.5;
							}
							.label {
								color: inherit;
								font-size: inherit;
								line-height: 1.5;
							}
							.text {
								color: inherit;
								font-size: inherit;
								line-height: 1.5;
							}
						}
						.collect_item {
							padding: 0 10px;
							display: inline-block;
							.icon {
								margin: 0 2px 0 0;
								color: inherit;
								display: none;
								font-size: inherit;
								line-height: 1.5;
							}
							.label {
								color: inherit;
								font-size: inherit;
								line-height: 1.5;
							}
							.text {
								color: inherit;
								font-size: inherit;
								line-height: 1.5;
							}
						}
						.view_item {
							padding: 0 10px;
							display: inline-block;
							.icon {
								margin: 0 2px 0 0;
								color: inherit;
								display: none;
								font-size: inherit;
								line-height: 1.5;
							}
							.label {
								color: inherit;
								font-size: inherit;
								line-height: 1.5;
							}
							.text {
								color: inherit;
								font-size: inherit;
								line-height: 1.5;
							}
						}
					}
				}
				.list-body1 {
					margin: 0 30px 0 0;
					display: inline-block;
					width: calc(28% - 30px);
					height: auto;
					order: 1;
					.list-item1 {
						cursor: pointer;
						margin: 0 0 20px;
						display: inline-block;
						width: calc(100% - 0px);
						position: relative;
						float: left;
						height: 290px;
						img {
							object-fit: cover;
							width: 100%;
							float: left;
							height: 100%;
						}
						.infoBox {
							padding: 10px 0;
							left: 0;
							bottom: 0;
							background: rgba(0,0,0,.3);
							width: 100%;
							position: absolute;
							.name {
								padding: 0 10px;
								overflow: hidden;
								color: #fff;
								white-space: nowrap;
								width: 100%;
								font-size: 14px;
								line-height: 24px;
								text-overflow: ellipsis;
							}
							.price {
								padding: 0 10px;
								color: #ff2424;
								font-size: 16px;
								line-height: 30px;
							}
							.time_item {
								padding: 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.publisher_item {
								padding: 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.like_item {
								padding: 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.collect_item {
								padding: 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.view_item {
								padding: 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
						}
					}
					.list-item2 {
						cursor: pointer;
						margin: 0;
						display: inline-block;
						width: calc(100% - 0px);
						position: relative;
						float: left;
						height: 290px;
						img {
							object-fit: cover;
							width: 100%;
							float: left;
							height: 100%;
						}
						.infoBox {
							padding: 10px 0;
							left: 0;
							bottom: 0;
							background: rgba(0,0,0,.3);
							width: 100%;
							position: absolute;
							.name {
								padding: 0 10px;
								overflow: hidden;
								color: #fff;
								white-space: nowrap;
								width: 100%;
								font-size: 14px;
								line-height: 24px;
								text-overflow: ellipsis;
							}
							.price {
								padding: 0 10px;
								color: #ff2424;
								font-size: 16px;
								line-height: 30px;
							}
							.time_item {
								padding: 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.publisher_item {
								padding: 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.like_item {
								padding: 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.collect_item {
								padding: 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.view_item {
								padding: 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
						}
					}
				}
				.list-body2 {
					margin: 0 0 0 30px;
					display: inline-block;
					width: calc(28% - 30px);
					height: auto;
					order: 3;
					.list-item1 {
						cursor: pointer;
						margin: 0 0 20px 0;
						display: inline-block;
						width: calc(100% - 0px);
						position: relative;
						float: left;
						height: 290px;
						img {
							object-fit: cover;
							width: 100%;
							float: left;
							height: 100%;
						}
						.infoBox {
							padding: 10px 0;
							left: 0;
							bottom: 0;
							background: rgba(0,0,0,.3);
							width: 100%;
							position: absolute;
							.name {
								padding: 0 10px;
								overflow: hidden;
								color: #fff;
								white-space: nowrap;
								width: 100%;
								font-size: 14px;
								line-height: 24px;
								text-overflow: ellipsis;
							}
							.price {
								padding: 0 10px;
								color: #ff2424;
								font-size: 16px;
								line-height: 30px;
							}
							.time_item {
								padding: 0 0 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.publisher_item {
								padding: 0 0 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.like_item {
								padding: 0 0 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.collect_item {
								padding: 0 0 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.view_item {
								padding: 0 0 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
						}
					}
					.list-item2 {
						cursor: pointer;
						margin: 0;
						display: inline-block;
						width: calc(100% - 0px);
						position: relative;
						float: left;
						height: 290px;
						img {
							object-fit: cover;
							width: 100%;
							float: left;
							height: 100%;
						}
						.infoBox {
							padding: 10px 0;
							left: 0;
							bottom: 0;
							background: rgba(0,0,0,.3);
							width: 100%;
							position: absolute;
							.name {
								padding: 0 10px;
								overflow: hidden;
								color: #fff;
								white-space: nowrap;
								width: 100%;
								font-size: 14px;
								line-height: 24px;
								text-overflow: ellipsis;
							}
							.price {
								padding: 0 10px;
								color: #ff2424;
								font-size: 16px;
								line-height: 30px;
							}
							.time_item {
								padding: 0 0 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.publisher_item {
								padding: 0 0 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.like_item {
								padding: 0 0 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.collect_item {
								padding: 0 0 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
							.view_item {
								padding: 0 0 0 10px;
								display: inline-block;
								.icon {
									margin: 0 2px 0 0;
									color: inherit;
									display: none;
									font-size: inherit;
									line-height: 1.5;
								}
								.label {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
								.text {
									color: inherit;
									font-size: inherit;
									line-height: 1.5;
								}
							}
						}
					}
				}
			}
			.moreBtn {
				border: 1px solid #ccc;
				cursor: pointer;
				border-radius: 50px;
				padding: 0 20px 0 0;
				margin: 20px auto;
				z-index: 999;
				background: url(http://codegen.caihongy.cn/20241203/45fb9c49bbe64cc494d7796030bafbcb.png) no-repeat 85% center / 20px,#fff;
				display: inline-block;
				width: 150px;
				line-height: 48px;
				position: inherit;
				text-align: center;
				.text {
					color: #999;
					font-size: 15px;
				}
				.icon {
					color: #333;
					display: none;
					font-size: 15px;
				}
			}
		}
	}
</style>
