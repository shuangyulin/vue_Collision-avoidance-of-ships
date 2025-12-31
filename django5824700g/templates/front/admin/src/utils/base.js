const base = {
    get() {
        return {
            url : "http://localhost:8080/django5824700g/",
            name: "django5824700g",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/front/dist/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "基于强化学习和大模型的船舶避碰系统"
        } 
    }
}
export default base
