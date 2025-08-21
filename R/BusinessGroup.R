#' 预览
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回测试数据集
#' @export
#'
#' @examples
#' BusinessGroup_previewServer()
BusinessGroup_previewServer <- function(input,output,session,dms_token,erp_token) {

  file_BusinessGroup = tsui::var_file('file_BusinessGroup')

  shiny::observeEvent(input$btn_BusinessGroup_view,{
    filename = file_BusinessGroup()
    data <- readxl::read_excel(filename)
    data = as.data.frame(data)
    data = tsdo::na_standard(data)
    tsui::run_dataTable2(id ='dt_BusinessGroup_res' ,data =data )

  })
}

#' 更新数据
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回测试数据集
#' @export
#'
#' @examples
#' BusinessGroup_updateServer()
BusinessGroup_updateServer <- function(input,output,session,dms_token,erp_token) {

  file_BusinessGroup = tsui::var_file('file_BusinessGroup')

  shiny::observeEvent(input$btn_BusinessGroup_update,{
    dms_token=dms_token
    filename = file_BusinessGroup()
    data <- readxl::read_excel(filename,col_types = c("text","text", "numeric", "text"))

    data = as.data.frame(data)
    data = tsdo::na_standard(data)

    tsda::db_writeTable2(token = erp_token,table_name = 'rds_erp_src_t_BusinessGroup_salorder',r_object = data,append = TRUE)
    mdltmBusinessGroupPkg::BusinessGroup_tm_bak(erp_token =erp_token )
    mdltmBusinessGroupPkg::BusinessGroup_tm_update(erp_token = erp_token)
    mdltmBusinessGroupPkg::BusinessGroup_tm_delete(erp_token = erp_token)
    tsui::pop_notice("更新完成")

  })
}

#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' BusinessGroupServer()
BusinessGroupServer <- function(input,output,session,dms_token,erp_token) {


  mdltmBusinessGroupServer::BusinessGroup_previewServer(input = input,output =output ,session = session,dms_token =dms_token,erp_token=erp_token )

  mdltmBusinessGroupServer::BusinessGroup_updateServer(input = input,output =output ,session = session,dms_token =dms_token ,erp_token=erp_token)





}
